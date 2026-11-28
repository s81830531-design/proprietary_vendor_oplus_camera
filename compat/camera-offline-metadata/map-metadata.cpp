#include <android/log.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
#include <cstdint>
#include <cstring>
#include <cerrno>

struct MapResult { void* pointer; size_t size; };
struct Header {
    uint32_t size, version, flags, entry_count, entry_capacity, entries_start;
    uint32_t data_count, data_capacity, data_start, padding;
    uint64_t vendor_id;
};
static_assert(sizeof(Header) == 48);
static bool fits(uint32_t start, uint32_t count, uint32_t unit, uint32_t limit) {
    return start <= limit && uint64_t(count) * unit <= uint64_t(limit - start);
}
extern "C" __attribute__((visibility("default")))
MapResult ktm_offline_metadata_map_v1(int fd, size_t requested, size_t offset) {
    constexpr uint64_t max_size = 64ULL * 1024 * 1024;
    struct stat st {};
    if (offset != 0 || fstat(fd, &st) != 0 || st.st_size < 48 ||
        uint64_t(st.st_size) > max_size) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmOfflineMeta", "reject fd=%d requested=%zu offset=%zu backing=%lld errno=%d", fd, requested, offset, static_cast<long long>(st.st_size), errno);
        return {nullptr, 0};
    }
    size_t backing = static_cast<size_t>(st.st_size);
    void* mapped = mmap(nullptr, backing, PROT_READ, MAP_SHARED, fd, 0);
    if (mapped == MAP_FAILED) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmOfflineMeta", "mmap failed fd=%d backing=%zu errno=%d", fd, backing, errno);
        return {nullptr, 0};
    }
    Header h {};
    std::memcpy(&h, mapped, sizeof(h));
    bool valid = h.version == 1 && h.size >= sizeof(h) && h.size <= backing &&
        h.entry_count <= h.entry_capacity && h.data_count <= h.data_capacity &&
        h.entries_start >= sizeof(h) &&
        fits(h.entries_start, h.entry_capacity, 16, h.size) &&
        fits(h.data_start, h.data_capacity, 1, h.size) &&
        uint64_t(h.entries_start) + uint64_t(h.entry_capacity) * 16 <= h.data_start;
    constexpr uint32_t widths[] = {1, 4, 4, 8, 8, 8};
    for (uint32_t n = 0; valid && n < h.entry_count; ++n) {
        const auto* entry = static_cast<const uint8_t*>(mapped) + h.entries_start + size_t(n) * 16;
        uint32_t count = 0, data_offset = 0;
        std::memcpy(&count, entry + 4, 4);
        std::memcpy(&data_offset, entry + 8, 4);
        uint8_t type = entry[12];
        if (type >= 6) { valid = false; break; }
        uint64_t bytes = uint64_t(count) * widths[type];
        if (bytes > 4 && (data_offset > h.data_count || bytes > uint64_t(h.data_count - data_offset))) valid = false;
    }
    if (!valid) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmOfflineMeta",
            "INVALID requested=%zu backing=%zu metadata=%u version=%u entries=%u/%u entryOffset=%u data=%u/%u dataOffset=%u",
            requested, backing, h.size, h.version,
            h.entry_count, h.entry_capacity, h.entries_start, h.data_count, h.data_capacity, h.data_start);
        munmap(mapped, backing);
        return {nullptr, 0};
    }
    // The caller allocates, copies and unmaps using the second result register.
    munmap(mapped, backing);
    mapped = mmap(nullptr, h.size, PROT_READ, MAP_SHARED, fd, 0);
    if (mapped == MAP_FAILED) {
        __android_log_print(ANDROID_LOG_ERROR, "KtmOfflineMeta", "metadata remap failed errno=%d", errno);
        return {nullptr, 0};
    }
    return {mapped, h.size};
}
