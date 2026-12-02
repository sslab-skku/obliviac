#ifndef __COMMON_H__
#define __COMMON_H__

#include <stdint.h>
#include <stddef.h>

#define WASM_EXPORT(name) __attribute__((export_name(name)))

#define RETURN_MAGIC 1234567890

// // Mimic read and write syscalls
inline int read(int fd, void *buf, size_t count)
{
    return 0;
}

inline int write(int fd, const void *buf, size_t count)
{
    return 0;
}

extern "C" {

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
}

// extern int global_allocation[8] = {-1, -1, -1, -1, -1, -1, -1, -1};

// Type-specific maximum sizes based on actual usage in crypto implementations
template<typename T>
struct vector_max_size {
    static const size_t value = 64; // Default fallback
};

// Specializations for specific types based on actual usage
template<>
struct vector_max_size<uint32_t> {
    static const size_t value = 1024; // AES and Twofish S-boxes need 1024
};

template<>
struct vector_max_size<uint16_t> {
    static const size_t value = 128; // KASUMI and MISTY need up to 128
};

template<>
struct vector_max_size<uint8_t> {
    static const size_t value = 64; // Smaller arrays for byte operations
};

template<>
struct vector_max_size<uint64_t> {
    static const size_t value = 64; // Camellia and other 64-bit crypto
};

// Simple vector replacement using static allocation with type-specific sizes
template<typename T>
class vector {
private:
    static const size_t MAX_SIZE = vector_max_size<T>::value;
    T data_array[MAX_SIZE]; // Static buffer sized for the specific type
    size_t size_val;

public:
    // Default constructor - no initialization needed
    vector() : size_val(0) {}
    
    // Constructor with size - only initialize requested size
    vector(size_t size) : size_val(size) {
        for(size_t i = 0; i < size; i++) {
            data_array[i] = T();
        }
    }
    
    // Copy constructor
    vector(const vector& other) : size_val(other.size_val) {
        for(size_t i = 0; i < size_val; i++) {
            data_array[i] = other.data_array[i];
        }
    }
    
    // Assignment operator
    vector& operator=(const vector& other) {
        if(this != &other) {
            size_val = other.size_val;
            for(size_t i = 0; i < size_val; i++) {
                data_array[i] = other.data_array[i];
            }
        }
        return *this;
    }
    
    // Destructor (no dynamic memory to free)
    ~vector() {}
    
    // Access operators
    T& operator[](size_t index) {
        return data_array[index];
    }
    
    const T& operator[](size_t index) const {
        return data_array[index];
    }
    
    // Size
    size_t size() const { return size_val; }
    
    // Data access
    T* data() { return data_array; }
    const T* data() const { return data_array; }
    
    // Reserve space without initialization
    void reserve(size_t new_size) {
        if (new_size > MAX_SIZE) {
            new_size = MAX_SIZE;
        }
        size_val = new_size;
    }
    
    // Resize - only initialize new elements if growing
    void resize(size_t new_size) {
        if (new_size > MAX_SIZE) {
            new_size = MAX_SIZE;
        }
        if (new_size > size_val) {
            // Initialize only new elements
            for(size_t i = size_val; i < new_size; i++) {
                data_array[i] = T();
            }
        }
        size_val = new_size;
    }
    
    // Get maximum capacity for this type
    size_t max_size() const { return MAX_SIZE; }
};

// Simple memmove replacement
void* memmove(void* dest, const void* src, size_t n) {
    char* d = (char*)dest;
    const char* s = (const char*)src;
    
    if (d < s) {
        for (size_t i = 0; i < n; i++) {
            d[i] = s[i];
        }
    } else {
        for (size_t i = n; i > 0; i--) {
            d[i-1] = s[i-1];
        }
    }
    return dest;
}

#endif 