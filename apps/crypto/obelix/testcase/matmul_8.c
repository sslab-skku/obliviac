#include "../../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif
#include <stdio.h>

#define INPUT_SIZE 8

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
    {56795, 46766, 12882, 28186, 23718, 8234, 2959, 2444},
    {18475, 38453, 4492, 13779, 5108, 30824, 28505, 64515},
    {39509, 7565, 14842, 26113, 14483, 54216, 20381, 65453},
    {27872, 12272, 24780, 13297, 23706, 41350, 45627, 33599},
    {22213, 36714, 25221, 60399, 2261, 54553, 38233, 30500},
    {46964, 31045, 971, 31179, 26809, 56719, 49208, 36449},
    {18008, 42267, 21843, 24592, 37966, 58157, 64413, 40545},
    {59198, 7904, 45904, 26206, 46547, 26420, 30029, 22834}
};

extern int in2[INPUT_SIZE][INPUT_SIZE] = {
    {52175, 21532, 31317, 21455, 16247, 31430, 57690, 11989},
    {18976, 15250, 6301, 44455, 24659, 17475, 58770, 60663},
    {53185, 59606, 19965, 7779, 45200, 42496, 18086, 23221},
    {48753, 6317, 32338, 60759, 55900, 42388, 9635, 11750},
    {60661, 20177, 10475, 8707, 30659, 19196, 50465, 51870},
    {28936, 53384, 2191, 29971, 21218, 6457, 13794, 39019},
    {58313, 44955, 963, 51597, 45555, 12292, 52470, 49896},
    {63229, 12480, 38280, 11554, 32679, 22309, 23959, 26735}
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
    FILE* fp = fopen("matmul_8_output.txt", "w");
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