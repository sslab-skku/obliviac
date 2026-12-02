#include <stdint.h>
#include <stdint.h>

static unsigned int res[200][200] = {
    {0, 0, 0, 0},
    {0, 0, 0, 0},
    {0, 0, 0, 0},
    {0, 0, 0, 0}
};


// [[clang::obelix]] int sample(int a, int b, int* c, int arr[]){
//     for (int i = 0; i < 100; i++) {
//         arr[*c] ^= a;
//         *c = a;
//         *c ^= b;
//     }
//     return *c;
// }

#define DEFINE_MATMUL(LEN) \
static unsigned int res##LEN[LEN][LEN] = { \
    {0, 0, 0, 0}, \
    {0, 0, 0, 0}, \
    {0, 0, 0, 0}, \
    {0, 0, 0, 0} \
}; \
[[clang::obelix]] void matmul##LEN(unsigned int r[][LEN], unsigned int m1[][LEN], unsigned int m2[][LEN])\
{\
    unsigned int i, j, k;\
    for (i = 0; i < LEN; i++)\
    {\
        for (j = 0; j < LEN; j++)\
        {\
            res##LEN[j][i] = 0;\
            for (k = 0; k < LEN; k++)\
                res##LEN[j][i] = res##LEN[j][i] + m1[i][k]*m2[k][j];\
        }\
    }\
\
    for (i = 0; i < LEN; i++)\
    for (j = 0; j < LEN; j++)\
        r[i][j] = res##LEN[j][i];\
}


DEFINE_MATMUL(10);
DEFINE_MATMUL(15);
DEFINE_MATMUL(20);
DEFINE_MATMUL(25);
DEFINE_MATMUL(30);
DEFINE_MATMUL(35);
DEFINE_MATMUL(40);
DEFINE_MATMUL(45);

DEFINE_MATMUL(50);
DEFINE_MATMUL(55);
DEFINE_MATMUL(60);
DEFINE_MATMUL(65);
DEFINE_MATMUL(70);
DEFINE_MATMUL(75);
DEFINE_MATMUL(80);
DEFINE_MATMUL(85);
DEFINE_MATMUL(90);
DEFINE_MATMUL(100);
DEFINE_MATMUL(110);
DEFINE_MATMUL(120);
DEFINE_MATMUL(130);
DEFINE_MATMUL(140);
DEFINE_MATMUL(150);
DEFINE_MATMUL(160);
DEFINE_MATMUL(170);
DEFINE_MATMUL(180);
DEFINE_MATMUL(190);

DEFINE_MATMUL(200);
DEFINE_MATMUL(400);