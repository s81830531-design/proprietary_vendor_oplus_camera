# Minimal OPlus Camera test. Do not include the full camera.mk.
PRODUCT_SOONG_NAMESPACES += vendor/oplus/camera

PRODUCT_PACKAGES += \
    OplusCamera

PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/product/framework/com.oplus.camera.unit.sdk.jar:$(TARGET_COPY_OUT_PRODUCT)/framework/com.oplus.camera.unit.sdk.jar \
    vendor/oplus/camera/configs/permissions/com.oplus.camera.unit.sdk.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.oplus.camera.unit.sdk.xml \
    vendor/oplus/camera/configs/permissions/privapp-permissions-oplus-camera.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-oplus-camera.xml \
    vendor/oplus/camera/configs/permissions/oplus-camera-default-permissions.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/default-permissions/oplus-camera-default-permissions.xml

# Dependencies declared by com.oplus.camera.unit.sdk.xml.
PRODUCT_PACKAGES += \
    oplus.camera.wrapper

PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/system_ext/framework/oplus.camera.stock.framework.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/oplus.camera.stock.framework.jar

# OPlus Camera private JNI shared libraries.
PRODUCT_PACKAGES += \
    oplus_camera_minimal_private_libAPSClient_alog_jni \
    oplus_camera_minimal_private_libCombineLut \
    oplus_camera_minimal_private_libCombineLutJni \
    oplus_camera_minimal_private_libOplusStringJNI \
    oplus_camera_minimal_private_liboplushwui_jni

# Allow the stock OPlus camera to use vendor camera privileged stream handling.
PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.oneplus.camera,com.oppo.camera,com.oplus.engineercamera,com.oplus.camera

# OPlus Camera: restore the core dependencies omitted by the minimal build.
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/product/framework/com.oplus.camera.unit.sdk.adapter.jar:$(TARGET_COPY_OUT_PRODUCT)/framework/com.oplus.camera.unit.sdk.adapter.jar \
    vendor/oplus/camera/prebuilt/system_ext/framework/androidx.camera.extensions.impl.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/androidx.camera.extensions.impl.jar

PRODUCT_VENDOR_PROPERTIES += \
    vendor.camera.aux.packagelist=android,com.oneplus.camera,com.oppo.camera,com.oplus.engineercamera,com.oplus.camera

$(call soong_config_set,camera,package_name,com.oplus.packageName)
$(call soong_config_set_bool,camera,allow_nonincreasing_timestamps,true)
$(call soong_config_set_bool,camera,override_format_from_reserved,true)

# Install APS JNI through proper prebuilt shared-library modules.
PRODUCT_PACKAGES += \
    ktm_oplus_camera_apsclient_jni_private \
    ktm_oplus_camera_apsclient_cmd_jni_private

# KTM_STOCK_CAMERA_ODM4_BEGIN
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/ktm/odm/etc/camera/CaliData/stereoParams_golden.bin:$(TARGET_COPY_OUT_ODM)/etc/camera/CaliData/stereoParams_golden.bin \
    vendor/oplus/camera/prebuilt/ktm/odm/etc/camera/stereoParams.bin:$(TARGET_COPY_OUT_ODM)/etc/camera/stereoParams.bin \
    vendor/oplus/camera/prebuilt/ktm/odm/etc/camera/config/pickref_params.xml:$(TARGET_COPY_OUT_ODM)/etc/camera/config/pickref_params.xml \
    vendor/oplus/camera/prebuilt/ktm/odm/etc/camera/config/sr_params.xml:$(TARGET_COPY_OUT_ODM)/etc/camera/config/sr_params.xml
# KTM_STOCK_CAMERA_ODM4_END

# Required by OPlus Camera CaptureDeferUtils.
PRODUCT_PRODUCT_PROPERTIES += ro.oplus.camera.defercap.support=1

PRODUCT_PACKAGES += oplus_camera_system_ext_libHeifEncoderWrapper

PRODUCT_PACKAGES += oplus_camera_system_ext_libNativeWinBuffExchange

PRODUCT_PACKAGES += ktm_oplus_camera_heifwinbuf_jni

PRODUCT_PACKAGES += oplus_camera_system_ext_liboplusheifwriter

# KTM_APS_METADATA_INIT_DIAGNOSTIC
PRODUCT_PACKAGES += libktm_aps_metadata_init

# KTM_OFFLINE_METADATA_LENGTH_FIX
PRODUCT_PACKAGES += libktm_offline_metadata_fix

# APS callback wake-lock dependency.
PRODUCT_PACKAGES += oplus_camera_system_ext_libapssuspend_jni_oplus

# KTM_UNIFIED_CAMERA_FEATURE_DEPS_V1
PRODUCT_PACKAGES += \
    ktm_camera_feature_private_libAncFilter_jni \
    ktm_camera_feature_private_libAncHumBokeh_jni \
    ktm_camera_feature_private_libAncHumanDoubleExposure_jni \
    ktm_camera_feature_private_libAncHumanRetain_jni_v2 \
    ktm_camera_feature_private_libAncHumanSegFigureFusion_jni \
    ktm_camera_feature_private_libAncHumanVideo_jni \
    ktm_camera_feature_private_libApsFaceBeautyPreviewProductJni \
    ktm_camera_feature_private_libApsSuperEISPreviewJni \
    ktm_camera_feature_private_libAvatarEngineRender \
    ktm_camera_feature_private_libAvatarEngineRenderNative \
    ktm_camera_feature_private_libFileExtender_jni \
    ktm_camera_feature_private_libHdrTransform_platform_jni \
    ktm_camera_feature_private_libMsEffectSdk \
    ktm_camera_feature_private_libOplusBlurPreviewJNI \
    ktm_camera_feature_private_libSuperTextWrapper \
    ktm_camera_feature_private_libXDocProcessSDK_jni \
    ktm_camera_feature_private_libXDocProcessSDK \
    ktm_camera_feature_private_libYTCommon \
    ktm_camera_feature_private_libarcsoft_panorama_burstcapture \
    ktm_camera_feature_private_libarcsoft_wideselfie \
    ktm_camera_feature_private_libextendfile \
    ktm_camera_feature_private_libjni_burstpmk \
    ktm_camera_feature_private_libjni_wideselfie \
    ktm_camera_feature_private_libjnisingleblur_api \
    ktm_camera_feature_private_libjnistblur_api \
    ktm_camera_feature_private_liblivephoto_frc_jni \
    ktm_camera_feature_private_libmpbase \
    ktm_camera_feature_private_libsingle_camera_bokeh2_native \
    ktm_camera_feature_private_libsingle_camera_bokeh_native \
    ktm_camera_feature_private_libst_mobile \
    ktm_camera_feature_private_libst_sticker_jni \
    oplus_camera_system_ext_libAPSClient_cmd_jni_extension_oplus \
    oplus_camera_system_ext_libOplusStringJNI_extension_oplus \
    oplus_camera_system_ext_libbinauralrenderer_wrapper_qti \
    oplus_camera_system_ext_libhoaeffects_qti \
    oplus_camera_system_ext_libhoaeffects_csim \
    oplus_camera_system_ext_libortc_so_oplus \
    oplus_camera_system_ext_libpenguin \
    oplus_camera_system_ext_libsatellite_audio_jni_oplus \
    oplus_camera_system_ext_libsoundtouch_oplus \
    oplus_camera_system_ext_libsoundtouch_jni_oplus \
    oplus_camera_system_ext_libsuperNight_oplus \
    oplus_camera_system_ext_libvr_amb_engine \
    oplus_camera_system_ext_vendor_oplus_hardware_cameraMDM_1_0 \
    oplus_camera_odm_libfusioninterpolation_arcsoft \
    ktm_camera_odm_sdk_sr_ref

PRODUCT_COPY_FILES += \
    vendor/oplus/camera/ktm-feature-deps/camera-data-labels.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/ktm-camera-data-labels.rc

# KTM_CAMERA_STOCK_10BIT_FEATURE_V1
# Stock ktm ODM property; camera.mk is not inherited by the minimal product.
PRODUCT_PRODUCT_PROPERTIES += oplus.software.camera.10bit=1

# KTM_CAMERA_MODES_BATCH2: stock runtime algorithm dependencies.
PRODUCT_PACKAGES += ktm_camera_stock_distortion ktm_camera_stock_eislive
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/ktm-modes-batch2/camera-log-labels.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/ktm-camera-log-labels.rc

# KTM_EIS_BUFFER_COMPAT_V1
PRODUCT_PACKAGES += libktm_eis_buffer_compat

# Optional stock OPlus framework compatibility; no event-reporting service.
PRODUCT_PRODUCT_PROPERTIES += ro.oplus.camera.framework_compat=true

# KTM_LONG_EXPOSURE_FAILURE_GUARD (SHA256-locked capture blob).
PRODUCT_PACKAGES += libktm_long_exposure_guard

# KTM_CAMERA_GALLERY_BRIDGE: explicit stock REVIEW -> installed ACTION_VIEW handler.
PRODUCT_PACKAGES += KtmCameraGalleryBridge
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/compat/camera-gallery-bridge/default-permissions.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/default-permissions/ktm-camera-gallery-bridge.xml

# KTM round 4: keep large capture results in FMQ instead of Binder parcels.
# CamX HAL reads the vendor setting; CameraDeviceClient reads resultFmqSize.
PRODUCT_VENDOR_PROPERTIES += ro.vendor.camera.res.fmq.size=8388608
PRODUCT_SYSTEM_PROPERTIES += ro.camera.resultFmqSize=8388608

# Required by OplusStringJNI for camera configuration decoding.
PRODUCT_PACKAGES += oplus_camera_odm_libOplusSecurity
