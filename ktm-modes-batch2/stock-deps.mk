LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := ktm_camera_stock_distortion
LOCAL_MODULE_STEM := libarcsoft_distortion_correction
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MULTILIB := 64
LOCAL_ODM_MODULE := true
LOCAL_SRC_FILES := prebuilt/libarcsoft_distortion_correction.so
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_ODM)/lib64
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := true
LOCAL_SHARED_LIBRARIES := libOpenCL libmpbase liblog libc libm libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := ktm_camera_stock_eislive
LOCAL_MODULE_STEM := libEISLive
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MULTILIB := 64
LOCAL_ODM_MODULE := true
LOCAL_SRC_FILES := prebuilt/libEISLive.so
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_ODM)/lib64
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := true
LOCAL_ALLOW_UNDEFINED_SYMBOLS := true
LOCAL_SHARED_LIBRARIES := liblog libsharebuffer libui libutils libnativewindow libc++_shared libGLESv3 libEGL libm libdl libc
LOCAL_SHARED_LIBRARIES += libktm_eis_buffer_compat
include $(BUILD_PREBUILT)
