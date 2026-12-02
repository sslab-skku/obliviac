#include "../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif

extern int output = 0;

uint64_t modexp_sq(uint64_t x) {
    return x * x;
}

uint64_t modexp_sqmul(uint64_t x, uint64_t m) {
    return x * x * m;
}

// Computes b^x mod n through modular exponentiation. Uses subroutines.
uint64_t modexp(uint64_t b, uint64_t x, uint64_t n)
{
    uint64_t result = 1;

    for(int i = 63; i >= 0; --i)
    {
        if((unsigned int)x & (1u << i))
        {
            result = modexp_sqmul(result, b);
        }
        else
        {
            result = modexp_sq(result);
        }

        result = result % n;
    }

    return result;
}

uint64_t entry(int repeat){
    uint64_t result = 0;

    // modexp(5, 93, 257);
    uint64_t b = 5;
    uint64_t x = 93;
    uint64_t n = 257;

    for(int i = 63; i >= 0; --i)
    {
        if((unsigned int)x & (1u << i))
        {
            result = modexp_sqmul(result, b);
        }
        else
        {
            result = modexp_sq(result);
        }

        result = result % n;
    }

    return result;
}