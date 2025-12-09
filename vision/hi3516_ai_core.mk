#  Copyright (c) 2022 HiSilicon (Shanghai) Technologies CO., LIMITED.
#  Licensed under the Apache License, Version 2.0 (the "License");
#  you may not use this file except in compliance with the License.
#  You may obtain a copy of the License at
#
#  http://www.apache.org/licenses/LICENSE-2.0
#
#  Unless required by applicable law or agreed to in writing, software
#  distributed under the License is distributed on an "AS IS" BASIS,
#  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#  See the License for the specific language governing permissions and
#  limitations under the License.

# Hisilicon ai sample makefile

# 编译所需的公共文件
include ./mk.param

# hi3516 vision root (keeps legacy WORKS_V0.N_DIR overrides working)
ifeq ($(strip $(HI3516_AI_CORE_DIR)),)
	ifneq ($(strip $(WORKS_V0.N_DIR)),)
		HI3516_AI_CORE_DIR := $(WORKS_V0.N_DIR)
	else
		HI3516_AI_CORE_DIR := $(abspath ./hi3516_ai_core)
	endif
endif

# 编译后生成的可执行文件名
TARGET := hi3516_ai_core_test

# 编译此工程需要依赖的.c文件
OPENCV_LIB_DIR = $(HI3516_AI_CORE_DIR)/third_party/output/opencv/lib
CHESS_DETECT_DIR = $(HI3516_AI_CORE_DIR)/applications/chess_detect

SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_isp.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_sys.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_vi.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_vo.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_vpss.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_venc.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_audio.c
SMP_SRCS += $(PLATRORM_COMMON_DIR)/sample_comm_sys.c
SMP_SRCS += $(SVP_COMMON_DIR)/sample_comm_nnie.c
SMP_SRCS += $(SVP_COMMON_DIR)/sample_comm_svp.c
SMP_SRCS += $(SVP_COMMON_DIR)/sample_comm_ive.c
SMP_SRCS += $(NNIE_SAMPLE_DIR)/sample_nnie_software/sample_svp_nnie_software.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/resnet_infer_process/resnet_infer_process.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/ext_util/base_interface.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/ext_util/misc_util.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/ext_util/posix_help.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/interconnection_server/hisignalling.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/mpp_help/src/ive_img.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/mpp_help/src/osd_img.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/mpp_help/src/vgs_img.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/third_party/src/iniparser/src/dictionary.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/third_party/src/iniparser/src/iniparser.c
SMP_SRCS += $(CHESS_DETECT_DIR)/nnie_work.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/samples/sample_media_ai.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/applications/audio_play/audio_play.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/applications/audio_play/adp/audio_aac_adp.c
SMP_SRCS += $(HI3516_AI_CORE_DIR)/applications/audio_play/adp/audio_dl_adp.c

# 编译此工程需要依赖的.cpp文件
CPP_SRCS += $(HI3516_AI_CORE_DIR)/samples/sample_media_opencv.cpp
CPP_SRCS += $(CHESS_DETECT_DIR)/chess_detect.cpp
CPP_SRCS += $(CHESS_DETECT_DIR)/frame_convert.cpp
CPP_SRCS += $(HI3516_AI_CORE_DIR)/samples/sample_ai_main.cpp

# 编译此工程需要包含的头文件
CFLAGS += -I$(NNIE_SAMPLE_DIR)/sample_nnie_software
CFLAGS += -I$(NNIE_SAMPLE_DIR)/smp
CFLAGS += -I$(HI3516_AI_CORE_DIR)/resnet_infer_process
CFLAGS += -I$(HI3516_AI_CORE_DIR)/samples
CFLAGS += -I$(HI3516_AI_CORE_DIR)/ext_util
CFLAGS += -I$(HI3516_AI_CORE_DIR)/interconnection_server
CFLAGS += -I$(HI3516_AI_CORE_DIR)/applications/hand_classify
CFLAGS += -I$(CHESS_DETECT_DIR)
CFLAGS += -I$(SVP_COMMON_DIR)
CFLAGS += -I$(HI3516_AI_CORE_DIR)/mpp_help/include
CFLAGS += -I$(HI3516_AI_CORE_DIR)/third_party/src/iniparser/src
CFLAGS += -I$(HI3516_AI_CORE_DIR)/applications/audio_play/adp
CFLAGS += -I$(HI3516_AI_CORE_DIR)/applications/audio_play
CFLAGS += -Wno-psabi -I$(HI3516_AI_CORE_DIR)/third_party/output/opencv/include/opencv4

# 编译此工程需要依赖的库函数
MPI_LIBS += -L$(OPENCV_LIB_DIR)
MPI_LIBS += -lopencv_world -lpthread -lrt -ldl

# 根据实际的类型设置，可以用set_sensor脚本设置
SENSOR0_TYPE = -DSENSOR0_TYPE=SONY_IMX335_MIPI_4M_30FPS_12BIT
SENSOR1_TYPE = -DSENSOR1_TYPE=SONY_IMX335_MIPI_4M_30FPS_12BIT
CFLAGS += $(SENSOR0_TYPE)
CFLAGS += $(SENSOR1_TYPE)

# 编译工程所需的mk文件
include ./sdk_linux.mk