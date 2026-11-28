#include <android/log.h>
#include <dlfcn.h>
#include <cstddef>
#include <cstdint>
#include <cstring>

// ONLY for the SHA256-locked KTM blob recorded in manifest.json.
// ARC_PT_GetResult was renamed to KTM_PT_GetResult; its code is unchanged.
// This rejects an already-failed processing context, rather than synthesizing
// a result or bypassing the algorithm's assertions.
namespace {
using GetResult = long (*)(void*, void*);

template <typename T> T readField(const void* object, std::size_t offset) {
    T value;
    std::memcpy(&value, static_cast<const std::uint8_t*>(object) + offset,
                sizeof(value));
    return value;
}

GetResult resolveOriginal() {
    // The original and this dependency belong to the same linker load group.
    void* symbol = dlsym(RTLD_DEFAULT, "KTM_PT_GetResult");
    if (symbol) return reinterpret_cast<GetResult>(symbol);
    // Also support local dlopen groups without adding a reverse DT_NEEDED.
    void* library = dlopen("/odm/lib64/libarcsoft_long_exposure_capture.so",
                           RTLD_NOW | RTLD_NOLOAD);
    if (!library) return nullptr;
    symbol = dlsym(library, "KTM_PT_GetResult");
    dlclose(library);
    return reinterpret_cast<GetResult>(symbol);
}
}  // namespace

extern "C" __attribute__((visibility("default")))
long ARC_PT_GetResult(void* handle, void* output) {
    // Let the original validate null arguments and the no-successful-frame case.
    // +0x1180 is the original's successful-frame flag, NOT its attempt counter.
    if (handle && output && readField<std::uint64_t>(handle, 0x1180) != 0) {
        void* holder = readField<void*>(handle, 0x1020);
        void* context = holder ? readField<void*>(holder, 0) : nullptr;
        if (context) {
            // The AddFrame pipeline returns this persistent error field. In the
            // supplied failing run it returned 44 (0x2c) repeatedly.
            const int error = readField<int>(context, 0x3f8);
            if (error != 0) {
                __android_log_print(ANDROID_LOG_ERROR, "KtmLongExposureGuard",
                        "GetResult skipped: AddFrame context error=%d (0x%x)",
                        error, static_cast<unsigned int>(error));
                return error;
            }
        }
    }
    // Do not cache a null resolution: another local group may load later.
    GetResult original = resolveOriginal();
    if (!original) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmLongExposureGuard",
                            "original KTM_PT_GetResult unavailable");
        return 5;  // Original blob's invalid-processing-state error, never success.
    }
    return original(handle, output);
}
