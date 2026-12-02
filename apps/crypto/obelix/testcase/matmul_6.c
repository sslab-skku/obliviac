#include "../../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif
#include <stdio.h>

#define INPUT_SIZE 6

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
    {51241, 64228, 51461, 19499, 25781, 2679},
    {49994, 57657, 59925, 34718, 51570, 24851},
    {56334, 31727, 60258, 13114, 26694, 56437},
    {14178, 46488, 35821, 16688, 15960, 26147},
    {54731, 46849, 35003, 39776, 25257, 15387},
    {50271, 8609, 43713, 25886, 12965, 8488}
};

extern int in2[INPUT_SIZE][INPUT_SIZE] = {
    {24252, 52377, 942, 30875, 55566, 36404},
    {56702, 17660, 36304, 32174, 51455, 57487},
    {43872, 44759, 62227, 45200, 43568, 24103},
    {31787, 24025, 23110, 19017, 20970, 54816},
    {54965, 28579, 50398, 2296, 2042, 49017},
    {63618, 50146, 30597, 23635, 20397, 21522}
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
    FILE* fp = fopen("matmul_6_output.txt", "w");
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