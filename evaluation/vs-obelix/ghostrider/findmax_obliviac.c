#include "common.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS
extern int output[1] = {0};

int $SYMBOL(int n, int h[])
{
    int i = 0;
    int m = 0;
    while (i < n) {
        if (h[i] > m) m = h[i];
        i++;
    }
    return m;
}

int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        res ^= $SYMBOL(INPUT_SIZE, in);
    }
    output[0] = res;
    return res;
}
