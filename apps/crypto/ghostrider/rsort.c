#include "../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif

// A utility function to get maximum value in arr[] 
int getMax(int arr[], int n) 
{ 
    int mx = arr[0]; 
    for (int i = 1; i < n; i++) 
        if (arr[i] > mx) 
            mx = arr[i]; 
    return mx; 
} 
  
// A function to do counting sort of arr[] according to 
// the digit represented by exp. 
void countSort(int arr[], int n, int exp) 
{ 
    int output[n]; // output array 
    int i, count[10] = {0}; 
  
    // Store count of occurrences in count[] 
    for (i = 0; i < n; i++) 
        count[ (arr[i]/exp)%10 ]++; 
  
    // Change count[i] so that count[i] now contains actual 
    //  position of this digit in output[] 
    for (i = 1; i < 10; i++) 
        count[i] += count[i - 1]; 
  
    // Build the output array 
    for (i = n - 1; i >= 0; i--) 
    { 
        output[count[ (arr[i]/exp)%10 ] - 1] = arr[i]; 
        count[ (arr[i]/exp)%10 ]--; 
    } 
  
    // Copy the output array to arr[], so that arr[] now 
    // contains sorted numbers according to current digit 
    for (i = 0; i < n; i++) 
        arr[i] = output[i]; 
} 
  
// The main function to that sorts arr[] of size n using  
// Radix Sort 
void radixsort(int arr[], int n) 
{ 
    // Find the maximum number to know number of digits 
    int m = getMax(arr, n); 
  
    // Do counting sort for every digit. Note that instead 
    // of passing digit number, exp is passed. exp is 10^i 
    // where i is current digit number 
    for (int exp = 1; m/exp > 0; exp *= 10) 
        countSort(arr, n, exp); 
} 
  

void suppress(int arr[], int n)
{
}
  
extern int in[64] = {
    14221, 18714, 62524, 29558, 50187, 56151, 41919, 6355, 43617, 33048, 35584, 43337, 11478, 58002, 23595, 39897, 
    47926, 33449, 48516, 32218, 28868, 10032, 21870, 20570, 44426, 52969, 3012, 33463, 9258, 41352, 12485, 19453, 
    32018, 24735, 11795, 3227, 6527, 49648, 24841, 12438, 36372, 31196, 24568, 54774, 42077, 15940, 49105, 46620, 
    17994, 58788, 36168, 43885, 57849, 49660, 3826, 53148, 21250, 28925, 47249, 55680, 47549, 62626, 60305, 54706
};
; 
// Driver program to test above functions 
int entry(int repeat) 
{ 
    // for (int i = 0; i < 64; i++) {
    //   read(0, &in[i], 2);
    // }
    for(int i=0; i<repeat; i++){
        int n = 64;
        radixsort(in, n); 
    }
    // write(1, in, 64*4);
    return RETURN_MAGIC; 
}
