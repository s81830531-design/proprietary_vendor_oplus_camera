# Minimal OPlus Camera private JNI libraries.
# Keep original ELF files in the OEM camera private directory.
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := oplus_camera_minimal_private_libAPSClient_alog_jni
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_INSTALLED_MODULE_STEM := libAPSClient-alog-jni.so
LOCAL_SRC_FILES := prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libAPSClient-alog-jni.so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oplus_camera_minimal_private_libCombineLut
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_INSTALLED_MODULE_STEM := libCombineLut.so
LOCAL_SRC_FILES := prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libCombineLut.so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oplus_camera_minimal_private_libCombineLutJni
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_INSTALLED_MODULE_STEM := libCombineLutJni.so
LOCAL_SRC_FILES := prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libCombineLutJni.so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oplus_camera_minimal_private_libOplusStringJNI
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_INSTALLED_MODULE_STEM := libOplusStringJNI.so
LOCAL_SRC_FILES := prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libOplusStringJNI.so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oplus_camera_minimal_private_liboplushwui_jni
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 64
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_MODULE_PATH_64 := $(TARGET_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64
LOCAL_INSTALLED_MODULE_STEM := liboplushwui_jni.so
LOCAL_SRC_FILES := prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/liboplushwui_jni.so
LOCAL_STRIP_MODULE := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)


# Explicitly include the OPlus Camera private APS prebuilts.
include vendor/oplus/camera/ktm-private-aps/aps-prebuilts.mk

# KTM_APS_METADATA_INIT_DIAGNOSTIC
include vendor/oplus/camera/ktm-private-aps/metadata-init.mk

# KTM_UNIFIED_CAMERA_FEATURE_DEPS_V1
include vendor/oplus/camera/ktm-feature-deps/feature-deps.mk

# KTM_CAMERA_MODES_BATCH2
include vendor/oplus/camera/ktm-modes-batch2/stock-deps.mk
