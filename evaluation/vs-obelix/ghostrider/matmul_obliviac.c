#include "common.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS
extern int output[1] = {0};

void $SYMBOL(int n, int a[][INPUT_SIZE], int b[][INPUT_SIZE], int c[][INPUT_SIZE])
{
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            c[i][j] = 0;
            for (int k = 0; k < n; ++k) {
                c[i][j] += a[i][k] * b[k][j];
            }
        }
    }
}

int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        $SYMBOL(INPUT_SIZE, in1, in2, out);
        res ^= out[INPUT_SIZE - 1][INPUT_SIZE - 1];
    }
    output[0] = res;
    return res;
}
