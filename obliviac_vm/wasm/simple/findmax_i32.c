// #include <stdint.h>

int findmax_i32(int *arr, int len) {
    int max = arr[0];
    for (int i = 0; i < len; i++) {
        int tmp = arr[i];
        if (tmp > max) {
            max = tmp;
        }
    }
    return max;
}