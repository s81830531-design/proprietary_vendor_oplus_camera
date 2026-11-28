# OnePlus Camera for OnePlus Ace 6 (KTM)

This repository contains the OPlus Camera package and the camera-specific
compatibility modules from a working KTM uwuAOSP source tree. The blobs and
configuration are device and firmware specific.

## Source tree integration

Check out this repository at `vendor/oplus/camera` and inherit
`vendor/oplus/camera/camera-minimal.mk` from your device product. Git LFS is
required to fetch the APK, JAR and shared library files. The stock camera APK
remains presigned.

KTM integration also needs the `vendor/oneplus/ktm` Soong namespace to
import `vendor/oplus/camera`, because the vendor long-exposure blob depends
on `libktm_long_exposure_guard`. For a generated vendor tree, add this import
to the device extraction configuration so it survives regeneration. The
`compat/` module names must be defined only once in the build. Existing
copies under `hardware/oplus` need to be consolidated by the integrator.

The target ROM must provide the required camera HAL, vendor libraries, OPlus
framework interfaces, framework compatibility, permissions and SELinux policy.
ROM-specific changes are the responsibility of the target ROM maintainer.
An optional bundled `liboplus-uah-client.so` declares a dependency on
`vendor.oplus.hardware.urcc-V1-ndk.so`. This prebuilt is not selected by
the current `camera-minimal.mk`. If selected by another integration, the
target must provide a compatible URCC interface and service.

The three modules in `compat/` provide the offline metadata, long exposure and
gallery bridge components. The long-exposure SELinux directory must be included
by the device configuration where needed.

## KTM stock extraction and patching

The extraction tool is owned by this repository. It reads an extracted stock
tree containing `odm/` and `vendor/`, checks SHA-256 for every input, and
writes patched files into a new staging directory. It requires Python 3.11+,
the Android tree's `tools/extract-utils`, its Python dependencies, and
`prebuilts/extract-tools/linux-x86/bin/patchelf-0_18`.

```sh
python3 vendor/oplus/camera/tools/extract_and_patch.py   --stock /path/to/extracted-stock   --android-root /path/to/android   --output /path/to/new-output
```

The output mirrors the stock partition paths. Review and integrate these files
with the target device vendor tree and its build definitions. The script does
not alter the target ROM tree. The manifest pins the stock files tested for
this KTM build. Different firmware versions require a separate review.

The long-exposure output uses a reproducible SONAME, dynamic-symbol and
dependency patch. Its key ELF sections and dynamic metadata match the current
working blob, while the complete ELF layout differs. Runtime validation of the
generated version is pending. The opaque `oplus_camera_config` edits reproduce
two 16-byte changes in the current local file; their meaning is not established.
The hardware configuration reproduces the current `enableAsciiLogging=1`.

## Status and attribution

This is a KTM-specific port in preparation. The camera APK and the gallery bridge, offline metadata, long exposure, EIS
and APS metadata modules were built successfully with uwuAOSP 17.0.183 for
KTM (cp2a user), using the namespace and duplicate-module integration described
above. A full ROM build, SELinux policy compilation, and device runtime testing
of this standalone checkout and its generated long-exposure blob remain pending. The repository includes
proprietary OnePlus/OPlus APKs, libraries and resources. Preserve their original
provenance and review redistribution permissions before publication. Existing
source copyright and license notices remain applicable.
