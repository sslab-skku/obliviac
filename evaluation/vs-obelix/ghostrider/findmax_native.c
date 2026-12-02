#include "native_runtime.c"

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS

__attribute__((noinline)) int $SYMBOL(int n, int h[])
{
    int i = 0;
    int m = 0;
    while (i < n) {
        if (h[i] > m) m = h[i];
        i++;
    }
    return m;
}

GHOSTRIDER_NATIVE_ENTRY_ATTR int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        res ^= $SYMBOL(INPUT_SIZE, in);
    }
    return res;
}

GHOSTRIDER_NATIVE_DEFINE_MAIN()
