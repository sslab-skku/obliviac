#include "common.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS
extern int output[1] = {0};

static int ${SYMBOL}_output[INPUT_SIZE] = {0};
static int ${SYMBOL}_count[16] = {0};

static void ${SYMBOL}_reset(int dst[])
{
    for (int i = 0; i < INPUT_SIZE; i++) dst[i] = in_src[i];
}

#define GHOSTRIDER_RADIX_PASS(SHIFT)                                            \
    for (int i = 0; i < 16; i++) ${SYMBOL}_count[i] = 0;                       \
    for (int i = 0; i < n; i++) {                                              \
        unsigned digit = (((unsigned)arr[i]) >> (SHIFT)) & 15u;                \
        ${SYMBOL}_count[digit]++;                                              \
    }                                                                          \
    for (int i = 1; i < 16; i++) ${SYMBOL}_count[i] += ${SYMBOL}_count[i - 1]; \
    for (int i = n - 1; i >= 0; i--) {                                         \
        unsigned digit = (((unsigned)arr[i]) >> (SHIFT)) & 15u;                \
        ${SYMBOL}_output[${SYMBOL}_count[digit] - 1] = arr[i];                 \
        ${SYMBOL}_count[digit]--;                                              \
    }                                                                          \
    for (int i = 0; i < n; i++) arr[i] = ${SYMBOL}_output[i]

void $SYMBOL(int arr[], int n)
{
    GHOSTRIDER_RADIX_PASS(0);
    GHOSTRIDER_RADIX_PASS(4);
    GHOSTRIDER_RADIX_PASS(8);
    GHOSTRIDER_RADIX_PASS(12);
    GHOSTRIDER_RADIX_PASS(16);
}

#undef GHOSTRIDER_RADIX_PASS

int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        ${SYMBOL}_reset(in);
        $SYMBOL(in, INPUT_SIZE);
        res ^= in[INPUT_SIZE - 1];
    }
    output[0] = res;
    return res;
}
