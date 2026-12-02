#include "common.h"
#include <stdint.h>

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS
extern int output[1] = {0};
int secret = $SECRET;

int $SYMBOL(int arr[], int l, int r, int x)
{
    while (l <= r) {
        int m = l + (r - l) / 2;
        if (arr[m] == x) return m;
        if (arr[m] < x) l = m + 1;
        else r = m - 1;
    }
    return -1;
}

int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        res ^= $SYMBOL(in, 0, INPUT_SIZE - 1, secret);
    }
    output[0] = res;
    return res;
}
