#include "../../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif
#include <stdio.h>

#define INPUT_SIZE 2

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
    {46640, 28593},
    {55180, 46023}
};

extern int in2[INPUT_SIZE][INPUT_SIZE] = {
    {3209, 30317},
    {20242, 56745}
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
    FILE* fp = fopen("matmul_2_output.txt", "w");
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