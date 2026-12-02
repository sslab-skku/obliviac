#include <stdint.h>
#include <stdlib.h>
#include "randombytes.h"

// Simple PRNG implementation for WebAssembly
// Using xorshift32 algorithm
static uint32_t prng_state = 0x12345678;

static uint32_t
xorshift32(void)
{
    uint32_t x = prng_state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    prng_state = x;
    return x;
}

static void
randombytes_custom_init(void)
{
    // Initialize with a fixed seed for now
    // In a real implementation, you might want to use a better seed source
    prng_state = 0x12345678;
}

static uint32_t
randombytes_custom_random(void)
{
    return xorshift32();
}

static void
randombytes_custom_buf(void * const buf, const size_t size)
{
    uint8_t *p = (uint8_t *)buf;
    size_t i;
    
    for (i = 0; i < size; i++) {
        p[i] = (uint8_t)(xorshift32() & 0xff);
    }
}

static uint32_t
randombytes_custom_uniform(const uint32_t upper_bound)
{
    uint32_t min;
    uint32_t r;

    if (upper_bound < 2) {
        return 0;
    }
    min = (1U + ~upper_bound) % upper_bound;
    do {
        r = xorshift32();
    } while (r < min);
    return r % upper_bound;
}

static const randombytes_implementation implementation = {
    .implementation_name = "custom",
    .random = randombytes_custom_random,
    .stir = NULL,
    .uniform = randombytes_custom_uniform,
    .buf = randombytes_custom_buf,
    .close = NULL,
};

int
randombytes_set_implementation(const randombytes_implementation *impl)
{
    return 0; // Ignore attempts to change implementation
}

const char *
randombytes_implementation_name(void)
{
    return implementation.implementation_name;
}

uint32_t
randombytes_random(void)
{
    return implementation.random();
}

void
randombytes_stir(void)
{
    // No-op
}

uint32_t
randombytes_uniform(const uint32_t upper_bound)
{
    return implementation.uniform(upper_bound);
}

void
randombytes_buf(void * const buf, const size_t size)
{
    implementation.buf(buf, size);
}

void
randombytes_buf_deterministic(void * const buf, const size_t size,
                            const unsigned char seed[randombytes_SEEDBYTES])
{
    // Use the seed to initialize the PRNG state
    prng_state = *(uint32_t *)seed;
    implementation.buf(buf, size);
}

size_t
randombytes_seedbytes(void)
{
    return randombytes_SEEDBYTES;
}

int
randombytes_close(void)
{
    return 0;
}

void
randombytes(unsigned char * const buf, const unsigned long long buf_len)
{
    randombytes_buf(buf, (size_t)buf_len);
} 