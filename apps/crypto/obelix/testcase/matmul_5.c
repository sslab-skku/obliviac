#include "../../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif
#include <stdio.h>

#define INPUT_SIZE 5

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
    {37156, 24977, 38778, 62198, 61447},
    {18242, 3390, 47835, 45724, 17680},
    {62602, 14820, 24669, 18963, 26225},
    {58888, 18409, 36802, 11472, 2091},
    {8963, 29372, 54212, 14590, 35265}
};

extern int in2[INPUT_SIZE][INPUT_SIZE] = {
    {23629, 62481, 51975, 39659, 45894},
    {61206, 19927, 53905, 5511, 50219},
    {45415, 48521, 51946, 59017, 21827},
    {17617, 14382, 44599, 17468, 65339},
    {44764, 4829, 24572, 10511, 64400}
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
    FILE* fp = fopen("matmul_5_output.txt", "w");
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