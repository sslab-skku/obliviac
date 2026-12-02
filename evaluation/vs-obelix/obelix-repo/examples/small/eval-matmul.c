#include "benchmark.h"

// #include "rand_arr_defs.generated.h"

#define _OBELIX_MATMUL(len) matmul##len##__obelix
#define OBELIX_MATMUL(len) _OBELIX_MATMUL(len)

#define _NATIVE_MATMUL(len) matmul##len
#define NATIVE_MATMUL(len) _NATIVE_MATMUL(len)


#define _IMPORT_MATMUL(LEN)\
    void matmul##LEN(unsigned int r[][LEN], unsigned int m1[][LEN], unsigned int m2[][LEN]);\
    [[clang::obelix("extern")]] \
    void OBELIX_MATMUL(LEN)(unsigned int r[][LEN], unsigned int m1[][LEN], unsigned int m2[][LEN]);

#define IMPORT_MATMUL(LEN) _IMPORT_MATMUL(LEN)

IMPORT_MATMUL(INPUT_SIZE);

#ifndef REPEAT_COUNT
#define REPEAT_COUNT 1000
#endif

#define _MY_CONCAT(a, b) a##b
#define MY_CONCAT(a, b) _MY_CONCAT(a, b)

int main(void)
{
    unsigned int result = 0;

    unsigned int mat_res[INPUT_SIZE][INPUT_SIZE] = {};
    unsigned int mat_1[INPUT_SIZE][INPUT_SIZE] = {8,};
    unsigned int mat_2[INPUT_SIZE][INPUT_SIZE] = {8,};


    MEASUREMENT_BASELINE_START(REPEAT_COUNT)
    {
        // result = 
            NATIVE_MATMUL(INPUT_SIZE)(mat_res, mat_1, mat_2);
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
            OBELIX_MATMUL(INPUT_SIZE)(mat_res, mat_1, mat_2);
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
