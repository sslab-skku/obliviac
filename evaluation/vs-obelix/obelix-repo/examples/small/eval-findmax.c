#include "benchmark.h"

#include "rand_arr_defs.generated.h"

extern unsigned int findmax_u32(unsigned int arr[], unsigned int N);
#ifndef NO_OBELIX
[[clang::obelix("extern")]] extern unsigned int OBELIX(findmax_u32)(unsigned int arr[], unsigned int N);
#endif

#ifndef INPUT_SIZE
#define INPUT_SIZE 1000
#endif

#define _MY_CONCAT(a, b) a##b
#define MY_CONCAT(a, b) _MY_CONCAT(a, b)

#ifndef REPEAT_COUNT
#define REPEAT_COUNT 1000
#endif

int main(void)
{
    unsigned int result = 0;

    warm_up(2000);


    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        result = 
        findmax_u32(MY_CONCAT(int_rand_arr_, INPUT_SIZE), INPUT_SIZE);
        // findmax_u32(int_rand_arr_10, 10);
        // findmax_u32(int_rand_arr_100, 100);
        // findmax_u32(int_rand_arr_200, 200);
        // findmax_u32(int_rand_arr_400, 400);
        // findmax_u32(int_rand_arr_800, 800);
        // findmax_u32(int_rand_arr_1000, 1000);
        // findmax_u32(int_rand_arr_10000, 10000);
    }
    MEASUREMENT_BASELINE_END()

    fprintf(stderr, "Result: %lu\n", result);

#ifndef NO_OBELIX
    MEASUREMENT_INSTRUMENTED_START() {
        result = 
        // OBELIX(findmax_u32)(int_rand_arr_10, 10);
        // OBELIX(findmax_u32)(int_rand_arr_100, 100);
        // OBELIX(findmax_u32)(int_rand_arr_200, 200);
        // OBELIX(findmax_u32)(int_rand_arr_400, 400);
        // OBELIX(findmax_u32)(int_rand_arr_800, 800);
        // OBELIX(findmax_u32)(int_rand_arr_1000, 1000);
        // OBELIX(findmax_u32)(int_rand_arr_2000, 2000);
        // OBELIX(findmax_u32)(int_rand_arr_1600, 1600);
        // OBELIX(findmax_u32)(int_rand_arr_10000, 10000);
        OBELIX(findmax_u32)(MY_CONCAT(int_rand_arr_, INPUT_SIZE), INPUT_SIZE);
    }
    MEASUREMENT_INSTRUMENTED_END()

    fprintf(stderr, "Result: %lu\n", result);
#endif

    return 0;
}
