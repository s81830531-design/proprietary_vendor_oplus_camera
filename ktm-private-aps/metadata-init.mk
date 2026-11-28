LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := libktm_aps_metadata_init
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_SRC_FILES := metadata-init.cpp
LOCAL_SHARED_LIBRARIES := libdl liblog
LOCAL_CPPFLAGS := -Wall -Wextra -Werror
include $(BUILD_SHARED_LIBRARY)
