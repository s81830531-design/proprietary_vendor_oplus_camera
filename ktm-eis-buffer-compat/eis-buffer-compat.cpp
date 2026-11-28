#include <android/log.h>
#include <new>
#include <ui/GraphicBuffer.h>
#include <ui/GraphicBufferMapper.h>

// Only libEISLive's renamed import calls this entry point.
extern "C" void ktm_eis_construct(
        void*, const native_handle_t*, int, unsigned int, unsigned int,
        int, unsigned int, unsigned long, unsigned int)
    __asm__("_ZN7android13GraphicBufferK1EPK13native_handleNS0_16HandleWrapMethodEjjijmj");

extern "C" __attribute__((visibility("default"))) void ktm_eis_construct(
        void* self, const native_handle_t* rawHandle, int method,
        unsigned int width, unsigned int height, int legacyFormat,
        unsigned int layerCount, unsigned long usage, unsigned int stride) {
    static_assert(sizeof(android::GraphicBuffer) <= 0xd30,
                  "GraphicBuffer grew: update guarded allocation patch first");
    auto& mapper = android::GraphicBufferMapper::get();
    android::ui::PixelFormat requested{};
    android::status_t status = mapper.getPixelFormatRequested(rawHandle, &requested);
    // Metadata APIs may require an imported handle. Import a separate temporary
    // reference for querying, then release it. Never consume the caller's handle.
    if (status != android::NO_ERROR) {
        buffer_handle_t imported = nullptr;
        status = mapper.importBufferNoValidate(rawHandle, &imported);
        if (status == android::NO_ERROR) {
            status = mapper.getPixelFormatRequested(imported, &requested);
            mapper.freeBuffer(imported);
        }
    }
    int format = legacyFormat;
    if (status == android::NO_ERROR) {
        format = static_cast<int>(requested);
        if (format != legacyFormat) {
            __android_log_print(ANDROID_LOG_INFO, "KtmEisBufferCompat",
                "format corrected: legacy=%d metadata=%d width=%u height=%u stride=%u",
                legacyFormat, format, width, height, stride);
        }
    } else {
        // Preserve the original constructor and failure behavior. No guessed
        // NV12/NV21/RGBA format and no exception suppression.
        __android_log_print(ANDROID_LOG_ERROR, "KtmEisBufferCompat",
                "metadata query failed: status=%d legacy=%d", status, legacyFormat);
    }
    new (self) android::GraphicBuffer(rawHandle,
            static_cast<android::GraphicBuffer::HandleWrapMethod>(method),
            width, height, format, layerCount, usage, stride);
}
