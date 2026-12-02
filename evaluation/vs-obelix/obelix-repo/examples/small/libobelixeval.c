#include <stdint.h>

// Example from https://github.com/adilahmad17/Obfuscuro/blob/master/eval/matmul/Enclave.cpp
// TODO We swapped indexes when writing to `res`, to prevent the compiler from inserting
// a `memcpy`. Actually this should be handled by calling a secure version of memcpy, while
// still allowing the compiler to fully optimize away the call.
static unsigned int res[4][4] = {
    {0, 0, 0, 0},
    {0, 0, 0, 0},
    {0, 0, 0, 0},
    {0, 0, 0, 0}
};

static unsigned int res8x8[8][8] = {
    0,
};

static unsigned int res5x5[5][5] = {
    0,
};

// Multiplies two 5x5 matrices.
[[clang::obelix]] void multiply5x5(unsigned int r[][5], unsigned int m1[][5], unsigned int m2[][5])
{
    unsigned int i, j, k;
    for (i = 0; i < 5; i++)
    {
        for (j = 0; j < 5; j++)
        {
            res[j][i] = 0;
            for (k = 0; k < 5; k++)
                res[j][i] = res[j][i] + m1[i][k]*m2[k][j];
        }
    }

    for (i = 0; i < 5; i++)
    for (j = 0; j < 5; j++)
        r[i][j] = res[j][i];
}

// Multiplies two 8x8 matrices Ntimes
[[clang::obelix]] void multiply8x8_Ntimes(unsigned int r[][8], unsigned int m1[][8], unsigned int m2[][8], unsigned int N)
{
    for(int cnt=0; cnt < N; cnt++){
        unsigned int i, j, k;
        for (i = 0; i < 8; i++)
        {
            for (j = 0; j < 8; j++)
            {
                res[j][i] = 0;
                for (k = 0; k < 8; k++)
                    res[j][i] = res[j][i] + m1[i][k]*m2[k][j];
            }
        }

        for (i = 0; i < 8; i++)
        for (j = 0; j < 8; j++)
            r[i][j] += res[j][i];
    }
}

// Multiplies two 8x8 matrices.
[[clang::obelix]] void multiply8x8(unsigned int r[][8], unsigned int m1[][8], unsigned int m2[][8])
{
    unsigned int i, j, k;
    for (i = 0; i < 8; i++)
    {
        for (j = 0; j < 8; j++)
        {
            res[j][i] = 0;
            for (k = 0; k < 8; k++)
                res[j][i] = res[j][i] + m1[i][k]*m2[k][j];
        }
    }

    for (i = 0; i < 8; i++)
    for (j = 0; j < 8; j++)
        r[i][j] = res[j][i];
}

// Multiplies two 4x4 matrices.
[[clang::obelix]] void multiply(unsigned int r[][4], unsigned int m1[][4], unsigned int m2[][4])
{
    unsigned int i, j, k;
    for (i = 0; i < 4; i++)
    {
        for (j = 0; j < 4; j++)
        {
            res[j][i] = 0;
            for (k = 0; k < 4; k++)
                res[j][i] = res[j][i] + m1[i][k]*m2[k][j];
        }
    }

    for (i = 0; i < 4; i++)
    for (j = 0; j < 4; j++)
        r[i][j] = res[j][i];
}

// Finds the maximum value in an array.
[[clang::obelix]] unsigned int findmax_u32(unsigned int arr[], unsigned int N)
{
    unsigned int i, max;
    max = arr[0];
    for (i = 0; i < N; i++)
    {
        if (arr[i] > max)
            max = arr[i];
    }
    return max;
}

// Finds the maximum value in an array.
[[clang::obelix]] unsigned int findmax_u8(unsigned char arr[], unsigned int N)
{
    unsigned int i, max;
    max = arr[0];
    for (i = 0; i < N; i++)
    {
        if (arr[i] > max)
            max = arr[i];
    }
    return max;
}


[[clang::noinline]] uint64_t modexp_sq(uint64_t x) {
    return x * x;
}

[[clang::noinline]] uint64_t modexp_sqmul(uint64_t x, uint64_t m) {
    return x * x * m;
}

// Computes b^x mod n through modular exponentiation. Uses subroutines.
[[clang::obelix]] uint64_t modexp(uint64_t b, uint64_t x, uint64_t n)
{
    uint64_t result = 1;

    for(int i = 63; i >= 0; --i)
    {
        if((unsigned int)x & (1u << i))
        {
            result = modexp_sqmul(result, b);
        }
        else
        {
            result = modexp_sq(result);
        }

        result = result % n;
    }

    return result;
}
