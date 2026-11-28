LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := ktm_oplus_camera_apsclient_jni_private
LOCAL_MODULE_STEM := libAPSClient-jni
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_SRC_FILES := ../prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libAPSClient-jni.so
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := libandroid libjnigraphics liblog libnativewindow libvndksupport
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := ktm_oplus_camera_apsclient_cmd_jni_private
LOCAL_MODULE_STEM := libAPSClient-cmd-jni
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_SRC_FILES := ../prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libAPSClient-cmd-jni.so
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := libandroid libjnigraphics liblog libnativewindow libvndksupport
include $(BUILD_PREBUILT)
