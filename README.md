# AlphaMeow

## 项目简介

2024年全国大学生嵌入式芯片与系统设计竞赛<==省二==>/全国大学生物联网设计竞赛（华为杯）<==国三==>

据科学研究，棋局对弈对孩子的智力发育具有显著的促进作用。为了便于普通人学习象棋这一中华民族的文化瑰宝，我们基于海思 Taurus & Pegasus AI 视觉开发套件基于OpenHarmony设计了一款AI视觉智慧象棋机器人。

本作品主要实现了以下功能：

1. Hi3516上部署Resnet-18分类网络进行棋子推理
2. Hi3861使用控制机械臂移动棋子位置
3.  华为云服务器作为智能大脑，实现AI下棋与AI语音等功能
4. 利用modelarts接入chatglm3以实现智能分析与问答
5. 系统整体分为初学者难度、普通难度和专家难度，对不同水平的用户进行针对式的练习
6. 搭建有配套小程序，方便操作机器人以及棋局回顾分析

## 项目结构

```shell
├── hi3516
│   ├── works_v0.N
│   │   ├── BUILD.gn
│   │   ├── ext_util
│   │   ├── interconnection_server
│   │   ├── mpp_help
│   │   ├── resnet_infer_process
│   │   ├── scenario
│   │   ├── smp
│   │   └── third_party
│   └── works_v0.N.mk
├── hi3861
│   ├── BUILD.gn
│   └── chessrobot
│       ├── BUILD.gn
│       ├── debug.c
│       ├── main.c
│       ├── oled_ssd1306.c
│       ├── oled_ssd1306.h
│       ├── pca9685.c
│       ├── pca9685.h
│       ├── ssd1306_fonts.c
│       ├── ssd1306_fonts.h
│       ├── wifi_connect.c
│       └── wifi_connect.h
└── README.md
```

## 版权声明

Copyright (c) 2024 大傻猫启动

