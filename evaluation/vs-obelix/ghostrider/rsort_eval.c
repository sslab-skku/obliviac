#include "benchmark.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE
#ifndef REPEAT_COUNT
#define REPEAT_COUNT $REPEAT_COUNT
#endif

$SOURCE_COMMENT
void $SYMBOL(int arr[], int n);
[[clang::obelix("extern")]] void ${SYMBOL}__obelix(int arr[], int n);

$DATA_DECLS
int output[1] = {0};

static void reset_input(int dst[])
{
    for (int i = 0; i < INPUT_SIZE; i++) dst[i] = in_src[i];
}

int main(void)
{
    int result = 0;

    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        reset_input(in_base);
        $SYMBOL(in_base, INPUT_SIZE);
        result ^= in_base[INPUT_SIZE - 1];
    }
    MEASUREMENT_BASELINE_END()
    fprintf(stderr, "Result: %d\n", result);

    MEASUREMENT_INSTRUMENTED_START()
    {
        reset_input(in_inst);
        ${SYMBOL}__obelix(in_inst, INPUT_SIZE);
        result ^= in_inst[INPUT_SIZE - 1];
    }
    MEASUREMENT_INSTRUMENTED_END()
    fprintf(stderr, "Result: %d\n", result);

    return 0;
}
