// bubble_sort.c

extern int g_data[] = {10, 4, 25, 18, 2};
extern int g_len = 5;


void bubble_sort(int arr[], int n) {
    for (int i = 0; i < n - 1; i++) {
        for (int j = 0; j < n - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}


int _start() {
    bubble_sort(g_data, g_len);
    return 0;
}