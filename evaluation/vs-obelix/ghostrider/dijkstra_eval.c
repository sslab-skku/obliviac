#include "benchmark.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE
#ifndef REPEAT_COUNT
#define REPEAT_COUNT $REPEAT_COUNT
#endif

$SOURCE_COMMENT
int $SYMBOL(int n, int s, int t, int e[][INPUT_SIZE]);
[[clang::obelix("extern")]] int ${SYMBOL}__obelix(int n, int s, int t, int e[][INPUT_SIZE]);

$DATA_DECLS
int output[1] = {0};

int main(void)
{
    int result = 0;

    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        result ^= $SYMBOL(INPUT_SIZE, 0, INPUT_SIZE - 1, in);
    }
    MEASUREMENT_BASELINE_END()
    fprintf(stderr, "Result: %d\n", result);

    MEASUREMENT_INSTRUMENTED_START()
    {
        result ^= ${SYMBOL}__obelix(INPUT_SIZE, 0, INPUT_SIZE - 1, in);
    }
    MEASUREMENT_INSTRUMENTED_END()
    fprintf(stderr, "Result: %d\n", result);

    return 0;
}
