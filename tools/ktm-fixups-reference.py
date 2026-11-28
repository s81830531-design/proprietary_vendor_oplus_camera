#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'hardware/oplus',
    'hardware/qcom-caf/sm8750',
    'vendor/oneplus/sm8750-common',
    'vendor/qcom/opensource/commonsys-intf/display',
]

blob_fixups: blob_fixups_user_type = {
    # KTM_HDR_RUS_READ_ONLY_V1: relabel existing XML on the next planned boot.
    'odm/etc/init/init.camera_update.rc': blob_fixup()
        .add_line_if_missing('    restorecon_recursive /data/vendor/camera_update'),

    # KTM_WDC_VENDOR_PROPERTY_PATH_V1
    # WDC reads property_get from the vendor namespace, not the system namespace.
    'odm/lib64/lib_rectify.so': blob_fixup()
        .binary_regex_replace(rb'/system/lib64/libcutils\.so\x00', b'/vendor/lib64/libcutils.so\x00'),

    # KTM_CAMERA_GRAPHICBUFFER_ALLOCATION_FIX
    # Stock blob allocates 0x100 bytes before calling GraphicBuffer constructors.
    # Current libui initializes members through offset 0xd28 (8 bytes).
    'odm/lib64/libsharebuffer_impl.so': blob_fixup()
        .binary_regex_replace(b'\x00\x20\x80\x52', b'\x00\xa6\x81\x52'),

    'odm/etc/camera/CameraHWConfiguration.config': blob_fixup()
        # Keep the comment out of the strict floating-point list parser.
        .regex_replace('(?m)^([ \\t]*pointZoomRatio_0x8009_0[ \\t]*=[ \\t]*1\\.0;[ \\t]*1\\.20;[ \\t]*1\\.48;[ \\t]*2\\.0)[ \\t]+# professional wide[ \\t]*$', '# professional wide\\n\\1')
        .regex_replace(r'(enableSWfdForThirdCamUnit += )TRUE', r'\1FALSE')
        # KTM_STANDARD_ZOOM_INPUT_FIX
        .regex_replace('(?ms)(^\\[SatSmoothZoom\\][^\\n]*\\n(?:(?!^\\[).)*?^[ \\t]*UseAIDLInput[ \\t]*=[ \\t]*)TRUE\\b', '\\1FALSE'),
    'odm/etc/init/init.camera_process.rc': blob_fixup()
        .regex_replace('    delete_recursion', '    #delete_recursion'),
    'odm/lib64/libAlgoProcess.so': blob_fixup()
        .replace_needed('android.hardware.graphics.common-V5-ndk.so', 'android.hardware.graphics.common-V7-ndk.so'),
    (
        'odm/lib64/libAncHumanSegFigureFusion.so',
        'odm/lib64/libFaceBeautyJni.so',
        'odm/lib64/libEIS.so',
        'odm/lib64/libHIS.so',
        'odm/lib64/libOPAlgoCamAiBeautyFaceRetouchCn.so',
        'odm/lib64/libOPAlgoCamAiUnifySkin.so',
        'odm/lib64/libOPAlgoCamFaceBeautyCap.so',
    ): blob_fixup()
        .clear_symbol_version('AHardwareBuffer_acquire')
        .clear_symbol_version('AHardwareBuffer_allocate')
        .clear_symbol_version('AHardwareBuffer_describe')
        .clear_symbol_version('AHardwareBuffer_lock')
        .clear_symbol_version('AHardwareBuffer_lockPlanes')
        .clear_symbol_version('AHardwareBuffer_release')
        .clear_symbol_version('AHardwareBuffer_unlock'),
    'odm/lib64/libextensionlayer.so': blob_fixup()
        .replace_needed('vendor.oplus.hardware.performance-V1-ndk_platform.so', 'vendor.oplus.hardware.performance-V1-ndk.so'),
    'odm/lib64/libsensorbridge.so': blob_fixup()
        .replace_needed('android.hardware.sensors-V2-ndk.so', 'android.hardware.sensors-V3-ndk.so'),
    'odm/etc/libnfc-nci.conf': blob_fixup()
        .regex_replace('NFC_DEBUG_ENABLED=1', 'NFC_DEBUG_ENABLED=0'),
    (
        'vendor/lib64/camera/components/com.qti.node.dewarp.so',
        'vendor/lib64/hw/com.qti.chi.override.so',
        'vendor/lib64/libcamximageformatutils.so',
        'vendor/lib64/libchifeature2.so',
        'vendor/lib64/vendor.qti.hardware.camera.offlinecamera-service-impl.so',
    ): blob_fixup()
        .replace_needed('android.hardware.graphics.allocator-V1-ndk.so', 'android.hardware.graphics.allocator-V2-ndk.so'),
    (
        'odm/bin/hw/vendor-oplus-hardware-touch-V2-hbp5-service',
        'vendor/lib64/libcamxcoreutils.so',
        'vendor/lib64/libcamxods.so',
    ): blob_fixup()
        .replace_needed('libtinyxml2.so', 'libtinyxml2-v34.so'),
}  # fmt: skip

# KTM_OFFLINE_METADATA_LENGTH_FIX
# Keep all prior fixups. Scope this addition to the offline service only.
import copy as _ktm_copy
_ktm_path = 'vendor/lib64/vendor.qti.hardware.camera.offlinecamera-service-impl.so'
_ktm_fix = blob_fixup()
for _ktm_key, _ktm_value in list(blob_fixups.items()):
    if _ktm_key == _ktm_path or (isinstance(_ktm_key, tuple) and _ktm_path in _ktm_key):
        _ktm_fix = _ktm_copy.deepcopy(_ktm_value)
        del blob_fixups[_ktm_key]
        if isinstance(_ktm_key, tuple):
            _ktm_remaining = tuple(x for x in _ktm_key if x != _ktm_path)
            if _ktm_remaining:
                blob_fixups[_ktm_remaining] = _ktm_value
        break
blob_fixups[_ktm_path] = (_ktm_fix
    .binary_regex_replace(b'_ZN4CamX7OsUtils6MemMapEimm\x00', b'ktm_offline_metadata_map_v1\x00')
    .binary_regex_replace(b"\x80\x00\x80R\x81\xff\xff\x90!\xc8\\\r\x91b\xff\xff\xf0B\xd4\x16\x91\\#T\x80R\x84\xff\xff\x90\x84\xa8\x10\x91\xe5\x03\x1b\\*\\('\x00\x94", b'\xf6\x03\x01\xaa\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5\x1f \x03\xd5')
    .add_needed('libktm_offline_metadata_fix.so'))

# KTM_CHI_CREATED_THREAD_JOIN_V1
# CHI StartThreads creates only the configured slots; stock StopThreads joins all 16.
# Keep all earlier allocator and other fixups while splitting the two target blobs.
import re as _ktm_chi_re
_ktm_chi_old = bytes.fromhex('60da40f9e1031faa54250e94600641f9e1031faa51250e94603241f9e1031faa4e250e94605e41f9e1031faa4b250e94608a41f9e1031faa48250e9460b641f9e1031faa45250e9460e241f9e1031faa42250e94600e42f9e1031faa3f250e94603a42f9e1031faa3c250e94606642f9e1031faa39250e94609242f9e1031faa36250e9460be42f9e1031faa33250e9460ea42f9e1031faa30250e94601643f9e1031faa2d250e94604243f9e1031faa2a250e94606e43f9e1031faa27250e94')
_ktm_chi_new = bytes.fromhex('74c20691800240f9a00000b4e1031faa52250e94400000359f0200f99462019168c21c919f0208ebe3feff54250000141f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d51f2003d5')
def _ktm_chi_fix_stop_threads(ctx, file, file_path, *args, **kwargs):
    with open(file_path, 'rb') as _stream:
        _data = _stream.read()
    if _data.count(_ktm_chi_new) == 1 and _ktm_chi_old not in _data:
        return
    if _data.count(_ktm_chi_old) != 1 or _ktm_chi_new in _data:
        raise RuntimeError('CHI StopThreads version mismatch; no bytes changed')
    _result = _ktm_chi_re.sub(_ktm_chi_re.escape(_ktm_chi_old), lambda _: _ktm_chi_new, _data)
    if len(_result) != len(_data):
        raise RuntimeError('CHI StopThreads size mismatch; no bytes changed')
    with open(file_path, 'wb') as _stream:
        _stream.write(_result)

for _ktm_chi_path in (
    'vendor/lib64/hw/com.qti.chi.override.so',
    'vendor/lib64/libchifeature2.so',
):
    _ktm_chi_fix = blob_fixup()
    for _ktm_chi_key, _ktm_chi_value in list(blob_fixups.items()):
        if _ktm_chi_key == _ktm_chi_path or (isinstance(_ktm_chi_key, tuple) and _ktm_chi_path in _ktm_chi_key):
            _ktm_chi_fix = _ktm_copy.deepcopy(_ktm_chi_value)
            del blob_fixups[_ktm_chi_key]
            if isinstance(_ktm_chi_key, tuple):
                _ktm_chi_rest = tuple(x for x in _ktm_chi_key if x != _ktm_chi_path)
                if _ktm_chi_rest:
                    blob_fixups[_ktm_chi_rest] = _ktm_chi_value
            break
    blob_fixups[_ktm_chi_path] = _ktm_chi_fix.call(_ktm_chi_fix_stop_threads)

# KTM preview beauty parameter compatibility; full version guard.
import hashlib as _ktm_slender_hash
_ktm_slender_old = bytes.fromhex('af3e40f9ef6968b8ff910171efb18c1aef7daf0a6f2d00b9af3e40f9ef01088bef0540b9ff910171efb18c1aef7daf0a6f3100b9af3e40f9ef01088bef0940b9ff910171efb18c1aef7daf0a6f3500b9af3e40f9ef01088bef0d40b9ff910171efb18c1aff910131efc18e1a6f3900b9af3e40f9ef01088b08510291ef1140b9ff910171efb18c1aff910131efc18e1aef030f4b6f3d00b9')
_ktm_slender_new = bytes.fromhex('b03e40f9f00300b41002088b0f0240b9ff910171efb18c1aef7daf0a6f2d00b90f0640b9ff910171efb18c1aef7daf0a6f3100b90f0a40b9ff910171efb18c1aef7daf0a6f3500b90f0e40b9ff910171efb18c1aff910131efc18e1a6f3900b90f1240b9ff910171efb18c1aff910131efc18e1aef030f4b6f3d00b9060000147f2d00b97f3100b97f3500b97f3900b97f3d00b908510291')
_ktm_slender_before = 'b560332525739c50e03e80f7af9a30a07344389874c59246777a2df0b63b8b58'
_ktm_slender_after = '92a1f9358fe3d0fdec1b16c5b8379079af27e43b7f7fe94fc5dd9dd2203d66ff'
def _ktm_slender_patch_bytes(data):
    digest = _ktm_slender_hash.sha256(data).hexdigest()
    if digest == _ktm_slender_after:
        return data
    if digest != _ktm_slender_before or data.count(_ktm_slender_old) != 1:
        raise RuntimeError('KTM Slender ABI guard mismatch; no bytes changed')
    result = data.replace(_ktm_slender_old, _ktm_slender_new, 1)
    if len(result) != len(data) or _ktm_slender_hash.sha256(result).hexdigest() != _ktm_slender_after:
        raise RuntimeError('KTM Slender output mismatch; no bytes changed')
    return result
def _ktm_slender_fix(ctx, file, file_path, *args, **kwargs):
    with open(file_path, 'rb') as stream:
        before = stream.read()
    after = _ktm_slender_patch_bytes(before)
    if after != before:
        with open(file_path, 'wb') as stream:
            stream.write(after)

blob_fixups['odm/lib64/lib2DSlender.so'] = blob_fixup().call(_ktm_slender_fix)

# KTM NCSHeartbeatMgr: never wait on an absent thread at these two owners.
import struct as _ktm_hb_struct
_ktm_hb_note = bytes.fromhex('040000001000000003000000474e55008cbd3256923d3c3f6f976e18da263fb6')
_ktm_hb_blocks = [{'name': 'dtor', 'start': 5192508, 'old': '601240f976691294601e40f9600000b4ef6512947f1e00f9602240f9600000b4bf6712947f2200f9', 'new': '601240f9400000b475691294601e40f9400000b4ee651294602240f9400000b4bf6712947ffe03a9'}, {'name': 'unregister', 'start': 5199212, 'old': '601240f9ea621294e003142aeb1640f9', 'new': '601240f920ffffb4e9621294f7ffff17'}]
def _ktm_hb_patch_bytes(data):
    if data[:6] != b'\x7fELF\x02\x01' or _ktm_hb_struct.unpack_from('<H',data,18)[0] != 183 or data.count(_ktm_hb_note) != 1:
        raise RuntimeError('NCS heartbeat library build mismatch; nothing changed')
    states=[]
    for item in _ktm_hb_blocks:
        old,new=bytes.fromhex(item['old']),bytes.fromhex(item['new'])
        if data.count(old)==1 and new not in data:states.append('old')
        elif data.count(new)==1 and old not in data:states.append('new')
        else:raise RuntimeError('NCS heartbeat target mismatch; nothing changed')
    if states==['new','new']:return data
    if states!=['old','old']:raise RuntimeError('Partially patched heartbeat library; nothing changed')
    out=data
    for item in _ktm_hb_blocks:out=out.replace(bytes.fromhex(item['old']),bytes.fromhex(item['new']),1)
    if len(out)!=len(data):raise RuntimeError('NCS heartbeat size mismatch')
    return out
def _ktm_hb_fix(ctx,file,file_path,*args,**kwargs):
    with open(file_path,'rb') as stream:before=stream.read()
    after=_ktm_hb_patch_bytes(before)
    if after!=before:
        with open(file_path,'wb') as stream:stream.write(after)

blob_fixups['vendor/lib64/hw/camera.qcom.so'] = blob_fixup().call(_ktm_hb_fix)

module = ExtractUtilsModule(
    'ktm',
    'oneplus',
    namespace_imports=namespace_imports,
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    add_firmware_proprietary_file=True,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 'sm8750-common', module.vendor
    )
    utils.run()
