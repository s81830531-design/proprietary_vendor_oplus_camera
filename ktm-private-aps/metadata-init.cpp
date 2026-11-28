#include <android/log.h>
#include <dlfcn.h>
#include <cstring>

extern "C" __attribute__((visibility("default")))
int JNI_OnLoad(void*, void*) {
    void* handle = dlopen("libJniMetaTransform.so", RTLD_NOW | RTLD_LOCAL);
    if (!handle) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmApsMetaInit", "dlopen failed: %s", dlerror());
        return -1;
    }
    dlerror();
    void* initSymbol = dlsym(handle, "_Z10loadAPSLibv");
    const char* error = dlerror();
    if (error || !initSymbol) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmApsMetaInit", "loadAPSLib symbol missing: %s", error ? error : "null");
        dlclose(handle);
        return -1;
    }
    void* ops = dlsym(handle, "gAPSOps");
    error = dlerror();
    if (error || !ops) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmApsMetaInit", "gAPSOps symbol missing: %s", error ? error : "null");
        dlclose(handle);
        return -1;
    }
    // Offsets verified against the SHA256-guarded stock libJniMetaTransform.so.
    void* acquire = nullptr;
    void* release = nullptr;
    std::memcpy(&acquire, static_cast<char*>(ops) + 0x1d8, sizeof(acquire));
    std::memcpy(&release, static_cast<char*>(ops) + 0x1e0, sizeof(release));
    if (!acquire || !release) {
        reinterpret_cast<int (*)()>(initSymbol)();
        std::memcpy(&acquire, static_cast<char*>(ops) + 0x1d8, sizeof(acquire));
        std::memcpy(&release, static_cast<char*>(ops) + 0x1e0, sizeof(release));
    }
    if (!acquire || !release) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmApsMetaInit", "initialization incomplete: acquire=%p release=%p", acquire, release);
        dlclose(handle);
        return -1;
    }
    __android_log_print(ANDROID_LOG_INFO, "KtmApsMetaInit", "metadata callbacks ready: acquire=%p release=%p", acquire, release);
    // Keep the library reference: callbacks remain in use until process exit.
    return 0x00010006;
}
