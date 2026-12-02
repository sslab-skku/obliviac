[[clang::obelix]] int $SYMBOL(int n, int h[])
{
    int i = 0;
    int m = 0;
    while (i < n) {
        int candidate = h[i];
        volatile unsigned take = (unsigned)(candidate > m);
        m = ghostrider_select_int(m, candidate, take);
        i++;
    }
    return m;
}
