#include "mbedtls/base64.h"

typedef int i32;
typedef unsigned int u32;
typedef unsigned char u8;

// // A simple manual string comparison function
// int my_strcmp(const char *s1, const char *s2) {
//     while (*s1 && *s2) {
//         if (*s1 != *s2)
//             return *s1 - *s2;
//         s1++;
//         s2++;
//     }
//     return *s1 - *s2;
// }

u32 eval_base64_fixed(void) {
    i32 ret = 0;
    size_t dataLen1;
    size_t dataLen2;

    // Test input: "Hello, World!!!" (15 characters, null terminator excluded)
    u8 test_in[] = "Hello, World!!!";
    u8 test_out1[32];  // Buffer for encoded result
    u8 test_out2[16];  // Buffer for decoded result

    // Using 15 as the length so the null terminator is not encoded.
    ret = mbedtls_base64_encode(test_out1, 32, &dataLen1, test_in, 15);
    if (ret != 0)
        return 0x8888;

    return *(u32*)test_out1;


    // // Expected encoded string when not including the null terminator.
    // const char expected[] = "SGVsbG8sIFdvcmxkISEh";

    // // Manually compare the result to the expected string.
    // int cmp = my_strcmp((const char *)test_out1, expected);
    // return cmp;
}