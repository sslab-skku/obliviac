#include "benchmark.h"
#include "rand_arr_defs.generated.h"

#define _OBELIX_HIST(len) hist##len##__obelix
#define OBELIX_HIST(len) _OBELIX_HIST(len)

#define _CONCAT(a, b) a##b
#define CONCAT(a, b) _CONCAT(a, b)

#define _NATIVE_HIST(len) hist##len
#define NATIVE_HIST(len) _NATIVE_HIST(len)

#define _IMPORT_HIST(LEN)\
    void hist##LEN(int a[], int c[]);\
    [[clang::obelix("extern")]] \
    void OBELIX_HIST(LEN)(int a[], int c[]);

#define IMPORT_HIST(LEN) _IMPORT_HIST(LEN)

IMPORT_HIST(INPUT_SIZE);
// IMPORT_HIST(4000);
// IMPORT_HIST(8000);
// IMPORT_HIST(10000);
// IMPORT_HIST(20000);
// IMPORT_HIST(40000);
// IMPORT_HIST(80000);
// IMPORT_HIST(100000);

#ifndef REPEAT_COUNT
#define REPEAT_COUNT 1000
#endif

int main(void)
{
    unsigned int result = 0;

    int out[INPUT_SIZE];
    int in[INPUT_SIZE];

    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        // result = 
            NATIVE_HIST(INPUT_SIZE)(out, CONCAT(int_rand_arr_, INPUT_SIZE));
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

    MEASUREMENT_INSTRUMENTED_START() {
        // result = 
            OBELIX_HIST(INPUT_SIZE)(out, CONCAT(int_rand_arr_, INPUT_SIZE));
        // OBELIX(findmax_u32)(int_rand_arr_10, 10);
        // OBELIX(findmax_u32)(int_rand_arr_100, 100);
        // OBELIX(findmax_u32)(int_rand_arr_200, 200);
        // OBELIX(findmax_u32)(int_rand_arr_400, 400);
        // OBELIX(findmax_u32)(int_rand_arr_800, 800);
        // OBELIX(findmax_u32)(int_rand_arr_1000, 1000);
        // OBELIX(findmax_u32)(int_rand_arr_2000, 2000);
        // OBELIX(findmax_u32)(int_rand_arr_1600, 1600);
        // OBELIX(findmax_u32)(int_rand_arr_10000, 10000);
        // OBELIX(findmax_u32)(MY_CONCAT(int_rand_arr_, INPUT_SIZE), INPUT_SIZE);
    }
    MEASUREMENT_INSTRUMENTED_END()

    fprintf(stderr, "Result: %lu\n", result);

    return 0;
}
