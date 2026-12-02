#include <stdint.h>

#define DEFINE_HIST(LEN) \
[[clang::obelix]] void hist##LEN(int a[], int c[]) {\
    int i;\
    int t, v;\
    for(i=0;i<LEN;i++)\
        c[i]=0;\
    i=0;\
    for(i=0;i<LEN;i++) {\
        v=a[i];\
        if(v>0) t=v%LEN;\
        else t=(0-v)%LEN;\
        c[t]=c[t]+1; \
    } \
}

DEFINE_HIST(1000);
DEFINE_HIST(2000);
DEFINE_HIST(4000);
DEFINE_HIST(8000);

DEFINE_HIST(10000);
DEFINE_HIST(20000);
DEFINE_HIST(40000);
DEFINE_HIST(80000);

DEFINE_HIST(100000);
DEFINE_HIST(200000);
DEFINE_HIST(400000);
DEFINE_HIST(800000);

  
// #define DEFINE_MATMUL(LEN) \
// [[clang::obelix]] void matmul##LEN(unsigned int r[][LEN], unsigned int m1[][LEN], unsigned int m2[][LEN])\
// {\
//     unsigned int i, j, k;\
//     for (i = 0; i < LEN; i++)\
//     {\
//         for (j = 0; j < LEN; j++)\
//         {\
//             res[j][i] = 0;\
//             for (k = 0; k < LEN; k++)\
//                 res[j][i] = res[j][i] + m1[i][k]*m2[k][j];\
//         }\
//     }\
// \
//     for (i = 0; i < LEN; i++)\
//     for (j = 0; j < LEN; j++)\
//         r[i][j] = res[j][i];\
// }

// DEFINE_MATMUL(10);
// DEFINE_MATMUL(15);