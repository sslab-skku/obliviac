#include "native_runtime.c"

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS

__attribute__((noinline)) void $SYMBOL(int a[], int c[])
{
    int i;
    int t, v;
    for (i = 0; i < INPUT_SIZE; i++) c[i] = 0;
    for (i = 0; i < INPUT_SIZE; i++) {
        v = a[i];
        if (v > 0) t = v % INPUT_SIZE;
        else t = (0 - v) % INPUT_SIZE;
        c[t] = c[t] + 1;
    }
}

GHOSTRIDER_NATIVE_ENTRY_ATTR int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        $SYMBOL(in, out);
        res ^= out[INPUT_SIZE - 1];
    }
    return res;
}

GHOSTRIDER_NATIVE_DEFINE_MAIN()
