#include "../../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif
#include <stdio.h>

#define INPUT_SIZE 4

void matmul(int n, int in1[][INPUT_SIZE], int in2[][INPUT_SIZE], int out[][INPUT_SIZE]) {
    int i, j, k;
    for (i = 0; i < n; i++) {
        for (j = 0; j < n; j++) {
            out[i][j] = 0;
            for (k = 0; k < n; k++) {
                out[i][j] += in1[i][k] * in2[k][j];
            }
        }
    }
}

extern int in1[INPUT_SIZE][INPUT_SIZE] = {
    {59120, 21705, 26939, 21040},
    {5275, 14560, 20457, 29169},
    {9535, 41372, 14286, 51779},
    {29499, 32850, 53906, 35471}
};

extern int in2[INPUT_SIZE][INPUT_SIZE] = {
    {36886, 48436, 33698, 25351},
    {3076, 39247, 23058, 31010},
    {38069, 9024, 3087, 41031},
    {36380, 27198, 21803, 49424}
};

extern int out[INPUT_SIZE][INPUT_SIZE] = {0};

// Driver program to test above function
int main() 
{ 
    // for (int i = 0; i < INPUT_SIZE; i++) {
    //   for (int j = 0; j < INPUT_SIZE; j++) {
    //     read(0, &in1[i][j], 2);
    //     read(0, &in2[i][j], 2);
    //   }
    // }
    matmul(INPUT_SIZE, in1, in2, out);
    // Write output to file
    FILE* fp = fopen("matmul_4_output.txt", "w");
    if (fp != NULL) {
        unsigned char* p = (unsigned char*)out;
        for(int i=0; i<INPUT_SIZE * INPUT_SIZE * (int)sizeof(int); i++) {
            fprintf(fp, "%02x", p[i]);
        }
        fputc('\n', fp);
        fclose(fp);
    }
    return 0;
}