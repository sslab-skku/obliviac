#include "benchmark.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE
#ifndef REPEAT_COUNT
#define REPEAT_COUNT $REPEAT_COUNT
#endif

$SOURCE_COMMENT
void $SYMBOL(int a[], int c[]);
[[clang::obelix("extern")]] void ${SYMBOL}__obelix(int a[], int c[]);

$DATA_DECLS
int output[1] = {0};

int main(void)
{
    int result = 0;

    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        $SYMBOL(in, out);
        result ^= out[INPUT_SIZE - 1];
    }
    MEASUREMENT_BASELINE_END()
    fprintf(stderr, "Result: %d\n", result);

    MEASUREMENT_INSTRUMENTED_START()
    {
        ${SYMBOL}__obelix(in, out);
        result ^= out[INPUT_SIZE - 1];
    }
    MEASUREMENT_INSTRUMENTED_END()
    fprintf(stderr, "Result: %d\n", result);

    return 0;
}
