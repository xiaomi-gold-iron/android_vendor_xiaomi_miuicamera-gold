#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

MIUICAMERA_PATH := vendor/xiaomi/miuicamera-gold

# Replace default AOSP / Lineage camera app
PRODUCT_NO_CAMERA := true

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(MIUICAMERA_PATH)

# Camera app, extension jar, shim, and JNI/HAL support libraries
PRODUCT_PACKAGES += \
    MiuiCamera \
    miui-cameraopt \
    libmiuicamera_shim.xiaomi \
    android.hardware.graphics.common-V5-ndk.miuicamera \
    android.hidl.memory.block@1.0.miuicamera \
    libcamera_algoup_jni.xiaomi \
    libcamera_ispinterface_jni.xiaomi \
    libcamera_mianode_jni.xiaomi \
    libcameradngimpl \
    libcameraimpl \
    libcameraopt \
    libcameraopt_jni \
    libcammsger \
    libmisys_jni.xiaomi \
    libmodemenhance_aidl_client \
    libmtkisp_metadata_sys \
    libopencl-camera \
    vendor.mediatek.hardware.camera.atms-V1-ndk.miuicamera \
    vendor.mediatek.hardware.camera.atms@1.0.miuicamera \
    vendor.mediatek.hardware.camera.isphal-V1-ndk.miuicamera \
    vendor.mediatek.hardware.camera.isphal@1.0.miuicamera \
    vendor.xiaomi.hardware.misys@1.0.miuicamera \
    vendor.xiaomi.hardware.misys@3.0.miuicamera \
    com.xiaomi.plugin.capbokeh \
    com.xiaomi.plugin.ldc \
    com.xiaomi.plugin.memcpy \
    com.xiaomi.plugin.mibokeh \
    com.xiaomi.plugin.morphohdr \
    com.xiaomi.plugin.skinbeautifier \
    com.xiaomi.plugin.superlowlight \
    com.xiaomi.plugin.swflip \
    libwa_dof

# Device features
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/configs/device_features/gold.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/gold.xml \
    $(MIUICAMERA_PATH)/configs/device_features/iron.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/iron.xml

# Permissions and allowlists
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/configs/default-permissions/default-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/default-permissions/default-permissions-miuicamera.xml \
    $(MIUICAMERA_PATH)/configs/permissions/miui-cameraopt.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/miui-cameraopt.xml \
    $(MIUICAMERA_PATH)/configs/permissions/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-miuicamera.xml \
    $(MIUICAMERA_PATH)/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/public.libraries-xiaomi.txt \
    $(MIUICAMERA_PATH)/configs/sysconfig/hiddenapi-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/sysconfig/hiddenapi-miuicamera.xml

# Universal AOSP properties for HyperOS / Leica camera support
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.com.google.lens.oem_camera_package=com.android.camera \
    ro.camera.sound.forced=0 \
    ro.miui.build.region=global \
    ro.miui.notch=1 \
    ro.miui.ui.version.code=816 \
    ro.miui.ui.version.name=V816 \
    ro.product.mod_device=gold_global

PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.android.camera \
    vendor.camera.aux.packagelist=com.android.camera,com.xiaomi.cameratest,com.xiaomi.factory.mmi,com.xiaomi.runin
