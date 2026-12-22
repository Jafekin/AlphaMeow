<p align="center">
  <picture>
    <source media="(max-width: 600px)" srcset="assets/readme/hero-phone.webp">
    <source media="(prefers-color-scheme: dark)" srcset="assets/readme/hero-dark.webp">
    <img src="assets/readme/hero-light.webp" width="100%" alt="AlphaMeow：会看棋盘，也会自己落子。木色象棋盘上有炮和卒，一枚长着猫耳朵的红色喵字棋子正向右落子。">
  </picture>
</p>

# AlphaMeow

AlphaMeow 是一套围绕“视觉 + 控制 + 云端 AI”打造的智慧象棋机器人解决方案，依托 HiSilicon Hi3516 (Taurus/Pegasus) 视觉平台和 Hi3861 无线微控制器配合华为云，实现棋子识别、策略推理、语音交互及机械臂操控。

## 项目简介

- 2024 全国大学生嵌入式芯片与系统设计竞赛省级二等奖
- 2024 全国大学生物联网设计竞赛（华为杯）国家级三等奖（语音模块寄掉被评委狠狠gank了，遗憾）

我们将视觉识别、机械执行和云端智能三条链路拆分成可独立演进的模块，并通过统一的通信协议和云端调度实现整机闭环。

## 核心特性

- **多模态感知**：Hi3516 侧部署 ResNet-18 推理 + OSD 管线，复用海思 MPP 与 OpenCV 提供的 IVE/VGS 能力。
- **精确执行**：Hi3861 侧驱动机械臂、OLED 反馈以及 Wi-Fi 网络，提供象棋移动的实时闭环控制。
- **云端协同**：华为云 ModelArts + ChatGLM3 结合自研服务，提供博弈引擎、语音播报与训练录。
- **多难度模式**：初/中/高三档 AI，配套小程序可回放棋谱、远程发起对局。

## 仓库结构

```text
AlphaMeow/
├── README.md
├── control/                         # Hi3861 控制侧（Git submodule: AlphaMeow_control）
│   └── src/applications/sample/wifi-iot/app/chessrobot/
│       ├── main.c                  # 机械臂控制与通信入口
│       ├── wifi_connect.c          # 网络接入
│       └── oled_ssd1306.*          # 状态显示
└── vision/
    ├── hi3516_ai_core.mk           # Hi3516 Linux Sample Makefile（本地调试）
    └── hi3516_ai_core/
        ├── BUILD.gn                # OpenHarmony GN 入口
        ├── applications/           # 原 scenario 目录，已按业务拆分
        │   ├── audio_play/
        │   └── chess_detect/
        ├── samples/                # 原 smp 目录，统一示例入口
        ├── ext_util/               # POSIX/接口适配工具
        ├── interconnection_server/ # HiSignalling 通信桥
        ├── mpp_help/               # IVE/OSD/VGS 封装
        ├── resnet_infer_process/   # ResNet-18 推理流程
        └── third_party/            # iniparser & OpenCV 4.5.5
```

## 快速开始

### 1. 获取代码

```powershell
git clone https://github.com/Jafekin/AlphaMeow.git --recurse-submodules
# 若已克隆
git submodule update --init --recursive
```

### 2. 视觉侧（Hi3516）构建

1. 准备海思 SDK：安装 `sdk_linux` 并确认 `toolchain`、`mpp_lib`、`opencv` 等路径与 `BUILD.gn` 中保持一致。
2. **GN / OpenHarmony 构建**：在源码根目录执行
	 ```bash
	 hb set                      # 选择 Hi3516 开发板 profile
	 hb build hi3516_ai_core:ohos_camera_ai_demo
	 ```
3. **Linux Sample 调试**：如需快速验证棋子推理，可在 `vision` 目录运行
	 ```bash
	 make -f hi3516_ai_core.mk HI3516_AI_CORE_DIR=$(pwd)/hi3516_ai_core
	 ```
4. 将生成的 `ohos_camera_ai_demo` 或 `hi3516_ai_core_test` 拷贝至开发板 `/userdata/bin`，并保证 `/userdata/lib` 中存在 `libopencv_world.so` 及 MPP 依赖。

### 3. 控制侧（Hi3861）构建

1. 进入 `control` 目录并执行 OpenHarmony Wifiiot 构建
	 ```bash
	 hb set
	 hb build wifiiot_applications_sample_wifi-iot_app_chessrobot
	 ```
2. 烧录至 Hi3861，使用小程序或串口命令与视觉侧交互。

### 4. 系统联调

1. 保证 Hi3516 与 Hi3861 处于同一局域网，Hi3516 侧 `interconnection_server` 将经 UDP/TCP 转发棋局状态。
2. 云端服务提供走子建议与语音播报，配置文件位于 `vision/hi3516_ai_core/third_party/src/iniparser`。

## 目录详解

- `vision/hi3516_ai_core/applications/chess_detect/`
	- `chess_detect.cpp` / `frame_convert.cpp`：基于 IVE 的棋盘标定与矫正。
	- `nnie_work.c`：ResNet-18 输入/输出编排与 NNIE 推理控制。
- `vision/hi3516_ai_core/applications/audio_play/`
	- `audio_play.c`：棋谱播报，与 `adp/` 目录中的 AAC/DL 适配层协同。
- `vision/hi3516_ai_core/samples/`
	- `sample_ai_main.cpp`：统一入口，调度音频播放、视觉推理与云端通信。
- `control/src/.../chessrobot/`
	- `pca9685.*`：舵机 PWM 控制。
	- `wifi_connect.*`：联网配置，支持热点复用。

## 开发规范与下一步

1. **模块边界**：新增视觉算法建议放入 `applications/<feature>`，再通过 `samples/sample_ai_main.cpp` 注入主循环。
2. **依赖管理**：第三方库统一放入 `vision/hi3516_ai_core/third_party`，必要时更新 `BUILD.gn` 与 `hi3516_ai_core.mk`，避免散落在业务目录。
3. **配置文件**：统一使用 `iniparser`，便于在云端/本地同步参数；推荐将自定义配置放进 `vision/hi3516_ai_core/config/`（可新建）。
4. **后续工作**（建议）：
	 - 云端策略与小程序接口文档化。
	 - 增加自动化脚本，一键同步 Hi3516 ↔ Hi3861 固件。
	 - 引入单元测试（如 `gtest`）覆盖关键图像处理流程。

## 版权声明

Copyright (c) 2024 大傻猫启动

本仓库包含的第三方组件（如 OpenCV、iniparser）遵循其各自许可证，请在分发前确认依赖许可兼容性。


