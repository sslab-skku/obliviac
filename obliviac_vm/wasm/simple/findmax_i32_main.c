#include "./findmax_i32.c"

int g_arr[] = {1, 2, 3, 4, 5};
int g_len = 5;

int entry() {
    int max = findmax_i32(g_arr, g_len);
    return max;
}