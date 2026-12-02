#include <stdint.h>
[[clang::obelix]] int sample(int a, int b, int* c, int arr[]){
    *c = a;
    *c ^= b;
    return *c;
}