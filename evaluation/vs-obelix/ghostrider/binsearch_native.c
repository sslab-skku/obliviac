#include "native_runtime.c"

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS
int secret = $SECRET;

__attribute__((noinline)) int $SYMBOL(int arr[], int l, int r, int x)
{
    while (l <= r) {
        int m = l + (r - l) / 2;
        if (arr[m] == x) return m;
        if (arr[m] < x) l = m + 1;
        else r = m - 1;
    }
    return -1;
}

GHOSTRIDER_NATIVE_ENTRY_ATTR int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        res ^= $SYMBOL(in, 0, INPUT_SIZE - 1, secret);
    }
    return res;
}

GHOSTRIDER_NATIVE_DEFINE_MAIN()
