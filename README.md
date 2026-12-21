# Redmi Note 13 5G / 13R Pro / POCO X6 Neo 5G (gold/iron) HyperOS Camera Addon

Prebuilt HyperOS Camera (`com.android.camera` v6.1.000660.1) for Xiaomi Redmi Note 13 5G / 13R Pro / POCO X6 Neo 5G (`gold` / `iron`).

## Requirements

- AOSP-based ROM
- `device/mediatek/sepolicy_vndr` included in the device tree

## Integration

1. Clone this repository to `vendor/xiaomi/miuicamera-gold` (or add it to your local manifest):

   ```xml
   <project name="android_vendor_xiaomi_miuicamera-gold" path="vendor/xiaomi/miuicamera-gold" remote="github" revision="main" />
   ```

2. Inherit `miuicamera.mk` in `device/xiaomi/gold/device.mk`:

   ```makefile
   $(call inherit-product-if-exists, vendor/xiaomi/miuicamera-gold/miuicamera.mk)
   ```

3. Include `BoardConfigVendor.mk` in `device/xiaomi/gold/BoardConfig.mk`:

   ```makefile
   -include vendor/xiaomi/miuicamera-gold/BoardConfigVendor.mk
   ```

## Device Tree Requirements

To allow `MiuiCamera` to load `MiAlgoEngine` plugins and read device camera properties:

1. **Expose vendor algo/plugin libraries in `configs/public.libraries.txt`** (`vendor/etc/public.libraries.txt`):

   ```text
   libOpenCL.so
   libmpbase.so
   libanc_dc_base.so
   libanc_night.so
   libanc_single_bokeh.so
   libanc_fullhdr.so
   libTrueSight.so
   libmorpho_Ldc.so
   libmorpho_ImageRefiner.so
   libmorpho_ImageRefinerLite.so
   libwa_dof.so
   libc++_shared.so
   libcom.xiaomi.pluginutils.so
   libmialgoengine.so
   libmialgoengine2.so
   libmialgo_ai_vision.so
   libmialgo_sd.so
   libmialgo_utils.so
   libneuron_adapter_mgvi.so
   com.xiaomi.plugin.capbokeh.so
   com.xiaomi.plugin.ldc.so
   com.xiaomi.plugin.memcpy.so
   com.xiaomi.plugin.mibokeh.so
   com.xiaomi.plugin.morphohdr.so
   com.xiaomi.plugin.skinbeautifier.so
   com.xiaomi.plugin.superlowlight.so
   com.xiaomi.plugin.swflip.so
   ```

2. **Label same-process HAL libraries in `sepolicy/vendor/file_contexts`:**

   ```text
   /vendor/lib(64)?/libmialgo.*\.so u:object_r:same_process_hal_file:s0
   /vendor/lib(64)?/libcom\.xiaomi\.pluginutils\.so u:object_r:same_process_hal_file:s0
   ```

3. **Allow reading camera config & marketname props in `sepolicy/private/platform_app.te`:**

   ```te
   get_prop(platform_app, system_gold_camera_config_prop)
   get_prop(platform_app, system_gold_marketname_prop)
   get_prop(priv_app, system_gold_camera_config_prop)
   get_prop(priv_app, system_gold_marketname_prop)
   ```

## Notes

- `MiuiCamera.apk` is stored as gzip-compressed chunks under `proprietary/system_ext/priv-app/MiuiCamera/` and reassembled at build time via Soong `genrule`.
- `PRODUCT_NO_CAMERA := true` and `overrides` are set automatically to replace Aperture / Camera2.
