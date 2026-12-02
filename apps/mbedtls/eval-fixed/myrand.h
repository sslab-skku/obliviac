#ifndef MYRAND_H
#define MYRAND_H
#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

static unsigned int g_seed = 1337;

static inline int fast_rand(void) {
  g_seed = (214013 * g_seed + 2531011);
  return (g_seed >> 16) & 0x7FFF;
}

static int myrand(void *rng_state, unsigned char *output, size_t len)
{
    size_t use_len;
    int rnd;

    if (rng_state != NULL) {
        rng_state  = NULL;
    }

    while (len > 0) {
        use_len = len;
        if (use_len > sizeof(int)) {
            use_len = sizeof(int);
        }

        // #ifndef __EMSCRIPTEN__
        rnd = fast_rand();
        // #endif
        memcpy(output, &rnd, use_len);
        output += use_len;
        len -= use_len;
    }

    return 0;
}

#endif