#include "../../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif
#include <stdio.h>

#define INPUT_SIZE 7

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
    {53379, 33530, 32752, 17728, 47111, 64395, 20714},
    {44548, 44720, 54304, 55316, 18450, 52222, 1863},
    {34893, 24928, 25912, 35704, 11423, 57172, 11126},
    {1688, 17131, 51983, 32148, 32074, 15591, 59121},
    {27354, 56547, 28210, 31467, 57672, 12254, 11998},
    {17770, 27687, 59867, 24208, 64040, 16481, 27047},
    {33241, 12216, 20364, 62361, 7178, 32605, 11481}
};

extern int in2[INPUT_SIZE][INPUT_SIZE] = {
    {41551, 53587, 59194, 35332, 35899, 42002, 882},
    {1811, 38165, 30334, 51861, 23013, 11121, 46149},
    {48914, 38052, 33299, 18353, 40408, 21235, 41521},
    {55736, 56154, 12403, 44623, 54857, 63883, 43239},
    {16701, 22224, 40214, 20575, 30552, 36797, 59621},
    {59149, 43963, 59077, 28083, 23249, 15181, 42912},
    {12018, 61456, 41502, 49157, 65439, 54833, 45528}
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
    FILE* fp = fopen("matmul_7_output.txt", "w");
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