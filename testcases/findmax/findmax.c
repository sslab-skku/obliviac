// findmax.c

// Function to find the maximum value in an array of integers
int findmax(int arr[], int n) {
    int max = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] > max)
            max = arr[i];
    }
    return max;
}

int _start() {
    int data[] = {10, 4, 25, 18, 2};
    int n = 5;
    int max = findmax(data, n);
    return max;
}