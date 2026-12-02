#include "mbedtls/base64.h"
#include "mbedtls_apps/common_types.h"

extern u8 in[32] = "Hello, World!!!";
extern u8 out1[32] = "PLACEHOLDER_STRING_32_CHARS_"; // Buffer for encoded result
extern u8 out2[32] = "PLACEHOLDER_STRING_32_CHARS_"; // Buffer for decoded result

int entry(int repeat) {
    int ret;
    int out_len;
    int out_len2;
    for(int i = 0; i < repeat; i++) {
        ret = mbedtls_base64_encode(out1, 32, &out_len, in, 15);
        if(ret != 0) {
            return ret;
        }   
        ret = mbedtls_base64_decode(out2, 32, &out_len2, out1, out_len);
        if(ret != 0) {
            return ret;
        }
    }
    return *(u32 *)out2;
}