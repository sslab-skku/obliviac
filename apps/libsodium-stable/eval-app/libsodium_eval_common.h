#ifndef LIBSODIUM_EVAL_COMMON_H
#define LIBSODIUM_EVAL_COMMON_H

// #define ROBUST_VERIFICATION

int strcmp(const char *str1, const char *str2) {
    while (*str1 && (*str1 == *str2)) {
        str1++;
        str2++;
    }
    return *(unsigned char *)str1 - *(unsigned char *)str2;
}


#endif
