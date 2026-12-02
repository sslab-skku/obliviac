// bubble_sort.c

extern int g_data[] = {10, 4, 25, 18, 2};
extern int g_len = 5;


void fill_arr(int arr[], int n, int value) {
    for (int i = 0; i < n; i++) {
        arr[i] = value;
    }
}


int _start() {
    fill_arr(g_data, g_len, 0xcafe);
    return 0;
}