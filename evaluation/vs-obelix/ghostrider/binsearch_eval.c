#include "benchmark.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE
#ifndef REPEAT_COUNT
#define REPEAT_COUNT $REPEAT_COUNT
#endif

$SOURCE_COMMENT
int $SYMBOL(int arr[], int l, int r, int x);
[[clang::obelix("extern")]] int ${SYMBOL}__obelix(int arr[], int l, int r, int x);

$DATA_DECLS
int secret = $SECRET;
int output[1] = {0};

int main(void)
{
    int result = 0;

    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        result ^= $SYMBOL(in, 0, INPUT_SIZE - 1, secret);
    }
    MEASUREMENT_BASELINE_END()
    fprintf(stderr, "Result: %d\n", result);

    MEASUREMENT_INSTRUMENTED_START()
    {
        result ^= ${SYMBOL}__obelix(in, 0, INPUT_SIZE - 1, secret);
    }
    MEASUREMENT_INSTRUMENTED_END()
    fprintf(stderr, "Result: %d\n", result);

    return 0;
}
