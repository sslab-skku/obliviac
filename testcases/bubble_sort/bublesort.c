void bubbleSort(int arr[], int n) {
    int i, j, temp;
    for (i = 0; i < n - 1; i++) {
        // Each pass, the largest element "bubbles" to the end
        for (j = 0; j < n - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                // Swap adjacent elements if they are in the wrong order
                temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}
int arr[] = {64, 34, 25, 12, 22, 11, 90};

int _start() {
    int index = 0;    
    int n = 7;
    bubbleSort(arr, n);
    return arr[index];
}