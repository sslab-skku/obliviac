#ifndef __COMMON_H__
#define __COMMON_H__

#include <stdint.h>
#include <stddef.h>

#define WASM_EXPORT(name) __attribute__((export_name(name)))

#define RETURN_MAGIC 1234567890

// // Mimic read and write syscalls
inline int read(int fd, void *buf, size_t count)
{
    // Our tests write the buf pointer manually, so we can just return 0 here.
    return 0;
}

inline int write(int fd, const void *buf, size_t count)
{
    // We will read the buf pointer from the host environment, so we can just return 0 here.
    return 0;
}

extern void* memset(void *s, int c, size_t n)
{
    for (size_t i = 0; i < n; i++)
    {
        ((char *)s)[i] = c;
    }
    return 0;
}

extern void* memcpy(void *dest, const void *src, size_t n)
{
    for (size_t i = 0; i < n; i++)
    {
        ((char *)dest)[i] = ((char *)src)[i];
    }
    return dest;
}

// extern int global_allocation[8] = {-1, -1, -1, -1, -1, -1, -1, -1};

#endif
