#ifndef MBEDTLS_APPS_API_H
#define MBEDTLS_APPS_API_H

#include "common_types.h"


#ifdef __cplusplus
extern "C" {
#endif

#ifndef WASM_EXPORT
#define WASM_EXPORT __attribute__((used)) __attribute__((visibility ("default")))
#endif

WASM_EXPORT u32 eval_aes(u32 repeat, u8 in[16], u8 key[16], u8 out[16]);

WASM_EXPORT i32 eval_base64(u32 repeat, u32 in_len, u32 out_len, u8 *in, u8 *out1,
                u8 *out2);

WASM_EXPORT i32 eval_md5(u32 repeat, u8 *in, u32 in_len, u8 out[16]);

WASM_EXPORT i32 eval_ecdh(u32 repeat, u8 secretBuf[256], u8 ecdhOurD[32]);


WASM_EXPORT int eval_rsa_pub_priv(int repeat, u8 buf[2048], u8 out[2048]);


#ifdef __cplusplus
}
#endif


#endif