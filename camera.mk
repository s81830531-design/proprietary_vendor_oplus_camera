PRODUCT_SOONG_NAMESPACES += vendor/oplus/camera

PRODUCT_PACKAGES += \
    OplusCamera \
    oplus.camera.wrapper \
    android.hardware.graphics.common-V3-ndk.vendor \
    oplus_camera_product_libAPSClient_cmd_jni \
    oplus_camera_product_libAPSClient_jni \
    oplus_camera_product_libAncFilter_jni \
    oplus_camera_product_libAncHumBokeh_jni \
    oplus_camera_product_libAncHumanDoubleExposure_jni \
    oplus_camera_product_libAncHumanRetain_jni_v2 \
    oplus_camera_product_libAncHumanSegFigureFusion_jni \
    oplus_camera_product_libAncHumanVideo_jni \
    oplus_camera_product_libApsFaceBeautyPreviewProductJni \
    oplus_camera_product_libAvatarEngineRender \
    oplus_camera_product_libAvatarEngineRenderNative \
    oplus_camera_product_libCombineLut \
    oplus_camera_product_libCombineLutJni \
    oplus_camera_product_libFileExtender_jni \
    oplus_camera_product_libOplusBlurPreviewJNI \
    oplus_camera_product_libOplusStringJNI \
    oplus_camera_system_ext_libOplusStringJNI_extension_oplus \
    oplus_camera_system_ext_libsuperNight_oplus \
    oplus_camera_system_ext_libAPSClient_cmd_jni_extension_oplus \
    oplus_camera_system_ext_libapssuspend_jni_oplus \
    oplus_camera_system_ext_libbinauralrenderer_wrapper_qti \
    oplus_camera_system_ext_libhoaeffects_qti \
    oplus_camera_system_ext_libsatellite_audio_jni_oplus \
    oplus_camera_system_ext_libortc_so_oplus \
    oplus_camera_system_ext_libsoundtouch_oplus \
    oplus_camera_system_ext_libsoundtouch_jni_oplus \
    oplus_camera_system_ext_libhoaeffects_csim \
    oplus_camera_system_ext_libvr_amb_engine \
    oplus_camera_product_libSuperTextWrapper \
    oplus_camera_product_libXDocProcessSDK_jni \
    oplus_camera_product_libXDocProcessSDK \
    oplus_camera_product_libYTCommon \
    oplus_camera_product_libarcsoft_wideselfie \
    oplus_camera_product_libarcsoft_panorama_burstcapture \
    oplus_camera_product_libjni_burstpmk \
    oplus_camera_product_libextendfile \
    oplus_camera_product_libjni_wideselfie \
    oplus_camera_product_libjnisingleblur_api \
    oplus_camera_product_libjnistblur_api \
    oplus_camera_product_libmpbase \
    oplus_camera_product_libsingle_camera_bokeh_native \
    oplus_camera_product_libsingle_camera_bokeh2_native \
    oplus_camera_product_libst_mobile \
    oplus_camera_product_libst_sticker_jni \
    oplus_camera_product_libHdrTransform_platform_jni \
    oplus_camera_odm_libOplusSecurity \
    oplus_camera_product_libAPSClient_alog_jni \
    oplus_camera_system_ext_libpenguin \
    oplus_camera_system_ext_libHeifEncoderWrapper \
    oplus_camera_system_ext_libNativeWinBuffExchange \
    oplus_camera_system_ext_liboplusheifwriter \
    oplus_camera_product_libApsSuperEISPreviewJni \
    oplus_camera_product_libMsEffectSdk \
    oplus_camera_product_liblivephoto_frc_jni \
    oplus_camera_odm_libfusioninterpolation_arcsoft \
    oplus_camera_system_ext_libbsproxy \
    oplus_camera_system_ext_liboplus_uah_client \
    oplus_camera_system_ext_vendor_oplus_hardware_cameraMDM_1_0


PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/system_ext/framework/oplus.camera.stock.framework.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/oplus.camera.stock.framework.jar \
    vendor/oplus/camera/prebuilt/system_ext/framework/androidx.camera.extensions.impl.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/androidx.camera.extensions.impl.jar \
    vendor/oplus/camera/prebuilt/product/framework/com.oplus.camera.unit.sdk.jar:$(TARGET_COPY_OUT_PRODUCT)/framework/com.oplus.camera.unit.sdk.jar \
    vendor/oplus/camera/prebuilt/product/framework/com.oplus.camera.unit.sdk.adapter.jar:$(TARGET_COPY_OUT_PRODUCT)/framework/com.oplus.camera.unit.sdk.adapter.jar \
    vendor/oplus/camera/configs/permissions/com.oplus.camera.unit.sdk.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.oplus.camera.unit.sdk.xml \
    vendor/oplus/camera/configs/permissions/privapp-permissions-oplus-camera.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-oplus-camera.xml \
    vendor/oplus/camera/configs/permissions/oplus-camera-default-permissions.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/default-permissions/oplus-camera-default-permissions.xml


PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.oneplus.camera,com.oppo.camera,com.oplus.engineercamera,com.oplus.camera \
    vendor.camera.aux.packagelist=android,com.oneplus.camera,com.oppo.camera,com.oplus.engineercamera,com.oplus.camera


PRODUCT_PRODUCT_PROPERTIES += \
    oplus.software.camera.10bit=1 \
    ro.camera.disableHeicUltraHDR=1 \
    ro.camera.enableCamera1MaxZsl=1 \
    ro.camera.notify_nfc=1 \
    ro.oplus.camera.defercap.all.quick.visible.support=1 \
    ro.oplus.camera.defercap.support=1 \
    ro.oplus.camera.facing.front.need.disable.nfc=1 \
    ro.oplus.camera.portrait.center.switch=oplus.switch.portrait.center \
    ro.oplus.camera.portrait_center.prefix=oplus.portrait.center. \
    ro.oplus.camera.quickshare.support=1 \
    ro.oplus.camera.speechassist=true \
    ro.oplus.camera.video.beauty.switch=oplus.switch.video.beauty \
    ro.oplus.camera.video_beauty.prefix=oplus.video.beauty. \
    ro.oplus.system.camera.flashlight=com.oplus.motor.flashlight \
    ro.oplus.system.camera.name=com.oplus.camera


$(call soong_config_set,camera,package_name,com.oplus.packageName)
$(call soong_config_set,camera,allow_nonincreasing_timestamps,true)
$(call soong_config_set_bool,camera,override_format_from_reserved,true)

# OPLUS_CAMERA_PRIVATE_JNI_BEGIN
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libAPSClient-alog-jni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libAPSClient-alog-jni.so \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libCombineLut.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libCombineLut.so \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libCombineLutJni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libCombineLutJni.so \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libOplusStringJNI.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libOplusStringJNI.so \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/liboplushwui_jni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/liboplushwui_jni.so
# OPLUS_CAMERA_PRIVATE_JNI_END

# OPlus Camera APS JNI libraries must be visible from the app native namespace.
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libAPSClient-jni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libAPSClient-jni.so \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libAPSClient-cmd-jni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libAPSClient-cmd-jni.so

# OPlus Camera HEIF/APS helper missing from the base ROM.
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/system_ext/lib64/libHeifWinBufExchg-jni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/libHeifWinBufExchg-jni.so

# OPlus Camera face-beauty preview JNI must be visible from app native namespace.
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/system_ext/priv-app/OplusCamera/lib/arm64/libApsFaceBeautyPreviewProductJni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/OplusCamera/lib/arm64/libApsFaceBeautyPreviewProductJni.so

# OPlus Camera super-resolution helper from stock ODM.
PRODUCT_COPY_FILES += \
    vendor/oplus/camera/prebuilt/odm/lib64/libsdk_sr_ref.so:$(TARGET_COPY_OUT_ODM)/lib64/libsdk_sr_ref.so
