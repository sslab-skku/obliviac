#include "benchmark.h"

void multiply(unsigned int r[][4], unsigned int m1[][4], unsigned int m2[][4]);
[[clang::obelix("extern")]] void OBELIX(multiply)(unsigned int r[][4], unsigned int m1[][4], unsigned int m2[][4]);

void multiply8x8(unsigned int r[][8], unsigned int m1[][8], unsigned int m2[][8]);
[[clang::obelix("extern")]] void OBELIX(multiply8x8)(unsigned int r[][8], unsigned int m1[][8], unsigned int m2[][8]);

void multiply5x5(unsigned int r[][5], unsigned int m1[][5], unsigned int m2[][5]);
[[clang::obelix("extern")]] void OBELIX(multiply5x5)(unsigned int r[][5], unsigned int m1[][5], unsigned int m2[][5]);

void multiply8x8_Ntimes(unsigned int r[][8], unsigned int m1[][8], unsigned int m2[][8],unsigned int N);
[[clang::obelix("extern")]] void OBELIX(multiply8x8_Ntimes)(unsigned int r[][8], unsigned int m1[][8], unsigned int m2[][8],unsigned int N);


int eval_matmul8x8_Ntimes(unsigned int N){
    unsigned int result8x8[8][8] = {};

    unsigned int mat8x8_1[8][8] = {
        {1, 1, 1, 1, 1, 1, 1, 1},
        {2, 2, 2, 2, 2, 2, 2, 2},
        {3, 3, 3, 3, 3, 3, 3, 3},
        {4, 4, 4, 4, 4, 4, 4, 4},
        {5, 5, 5, 5, 5, 5, 5, 5},
        {6, 6, 6, 6, 6, 6, 6, 6},
        {7, 7, 7, 7, 7, 7, 7, 7},
        {8, 8, 8, 8, 8, 8, 8, 8}
    };

    unsigned int mat8x8_2[8][8] = {
        {1, 1, 1, 1, 1, 1, 1, 1},
        {2, 2, 2, 2, 2, 2, 2, 2},
        {3, 3, 3, 3, 3, 3, 3, 3},
        {4, 4, 4, 4, 4, 4, 4, 4},
        {5, 5, 5, 5, 5, 5, 5, 5},
        {6, 6, 6, 6, 6, 6, 6, 6},
        {7, 7, 7, 7, 7, 7, 7, 7},
        {8, 8, 8, 8, 8, 8, 8, 8}
    };

    MEASUREMENT_BASELINE_START(1)
    {
      multiply8x8_Ntimes(result8x8, mat8x8_1, mat8x8_2, N);
    }
    MEASUREMENT_BASELINE_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result8x8[i][j]);
        fprintf(stderr, "\n");
    }

    MEASUREMENT_INSTRUMENTED_START()
    {
      OBELIX(multiply8x8_Ntimes)(result8x8, mat8x8_1, mat8x8_2, N);
    }
    MEASUREMENT_INSTRUMENTED_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result8x8[i][j]);
        fprintf(stderr, "\n");
    }

    return 0;
}

int eval_matmul8x8(){
    unsigned int result8x8[8][8] = {};

    unsigned int mat8x8_1[8][8] = {
        {1, 1, 1, 1, 1, 1, 1, 1},
        {2, 2, 2, 2, 2, 2, 2, 2},
        {3, 3, 3, 3, 3, 3, 3, 3},
        {4, 4, 4, 4, 4, 4, 4, 4},
        {5, 5, 5, 5, 5, 5, 5, 5},
        {6, 6, 6, 6, 6, 6, 6, 6},
        {7, 7, 7, 7, 7, 7, 7, 7},
        {8, 8, 8, 8, 8, 8, 8, 8}
    };

    unsigned int mat8x8_2[8][8] = {
        {1, 1, 1, 1, 1, 1, 1, 1},
        {2, 2, 2, 2, 2, 2, 2, 2},
        {3, 3, 3, 3, 3, 3, 3, 3},
        {4, 4, 4, 4, 4, 4, 4, 4},
        {5, 5, 5, 5, 5, 5, 5, 5},
        {6, 6, 6, 6, 6, 6, 6, 6},
        {7, 7, 7, 7, 7, 7, 7, 7},
        {8, 8, 8, 8, 8, 8, 8, 8}
    };

    // MEASUREMENT_BASELINE_START(10)
    MEASUREMENT_BASELINE_START(100*1000)
    {
        multiply8x8(result8x8, mat8x8_1, mat8x8_2); 
    }
    MEASUREMENT_BASELINE_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result8x8[i][j]);
        fprintf(stderr, "\n");
    }

    MEASUREMENT_INSTRUMENTED_START()
    {
        OBELIX(multiply8x8)(result8x8, mat8x8_1, mat8x8_2);
    }
    MEASUREMENT_INSTRUMENTED_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result8x8[i][j]);
        fprintf(stderr, "\n");
    }

    return 0;
}

int eval_matmul5x5(void)
{
    unsigned int result[5][5] = {};

    unsigned int mat1[5][5] = {
                    {1, 1, 1, 1, 1},
                    {2, 2, 2, 2, 2},
                    {3, 3, 3, 3, 3},
                    {4, 4, 4, 4, 4},
                    {5, 5, 5, 5, 5}
                    };

    unsigned int mat2[5][5] = {
                    {1, 1, 1, 1, 1},
                    {2, 2, 2, 2, 2},
                    {3, 3, 3, 3, 3},
                    {4, 4, 4, 4, 4},
                    {5, 5, 5, 5, 5}
                    };



    MEASUREMENT_BASELINE_START(100 * 1000)
    {
        multiply5x5(result, mat1, mat2); 
    }
    MEASUREMENT_BASELINE_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result[i][j]);
        fprintf(stderr, "\n");
    }

    MEASUREMENT_INSTRUMENTED_START()
    {
        OBELIX(multiply5x5)(result, mat1, mat2);
    }
    MEASUREMENT_INSTRUMENTED_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result[i][j]);
        fprintf(stderr, "\n");
    }

    return 0;
}


int eval_matmul4x4(void)
{
    unsigned int result[4][4] = {};

    unsigned int mat1[4][4] = {{1, 1, 1, 1},
                    {2, 2, 2, 2},
                    {3, 3, 3, 3},
                    {4, 4, 4, 4}};

    unsigned int mat2[4][4] = {{1, 1, 1, 1},
                    {2, 2, 2, 2},
                    {3, 3, 3, 3},
                    {4, 4, 4, 4}};



    MEASUREMENT_BASELINE_START(100 * 1000)
    {
        multiply(result, mat1, mat2); 
    }
    MEASUREMENT_BASELINE_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result[i][j]);
        fprintf(stderr, "\n");
    }

    MEASUREMENT_INSTRUMENTED_START()
    {
        OBELIX(multiply)(result, mat1, mat2);
    }
    MEASUREMENT_INSTRUMENTED_END()

    fprintf(stderr, "Result: \n");
    for(int i = 0; i < 4; ++i)
    {
        for(int j = 0; j < 4; ++j)
            fprintf(stderr, "%d ", result[i][j]);
        fprintf(stderr, "\n");
    }

    return 0;
}

int main()
{
    warm_up(5000);
    eval_matmul4x4();
    // eval_matmul8x8();
    // eval_matmul8x8_Ntimes(1000*10);
    return 0;
}