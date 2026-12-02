#include <sodium.h>
#include "libsodium_eval_common.h"

// TODO_VERIFICATION

// Test vectors for HChaCha20
typedef struct {
    const char key[65];  // 32 bytes * 2 + 1 for null terminator
    const char in[33];   // 16 bytes * 2 + 1
    const char out[65];  // 32 bytes * 2 + 1
} HChaCha20TV;

static const HChaCha20TV hchacha20_tvs[] = {
    { "24f11cce8a1b3d61e441561a696c1c1b7e173d084fd4812425435a8896a013dc",
      "d9660c5900ae19ddad28d6e06e45fe5e",
      "5966b3eec3bff1189f831f06afe4d4e3be97fa9235ec8c20d08acfbbb4e851e3" },
    { "80a5f6272031e18bb9bcd84f3385da65e7731b7039f13f5e3d475364cd4d42f7",
      "c0eccc384b44c88e92c57eb2d5ca4dfa",
      "6ed11741f724009a640a44fce7320954c46e18e0d7ae063bdbc8d7cf372709df" }
};

// Test vectors for XChaCha20
static const unsigned char key[32] = {
    0x1b, 0x27, 0x55, 0x64, 0x73, 0xe9, 0x85, 0xd4,
    0x62, 0xcd, 0x51, 0x19, 0x7a, 0x9a, 0x46, 0xc7,
    0x60, 0x09, 0x54, 0x9e, 0xac, 0x64, 0x74, 0xf2,
    0x06, 0xc4, 0xee, 0x08, 0x44, 0xf6, 0x83, 0x89
};

static const unsigned char nonce[24] = {
    0x69, 0x69, 0x6e, 0xe9, 0x55, 0xb6, 0x2b, 0x73,
    0xcd, 0x62, 0xbd, 0xa8, 0x75, 0xfc, 0x73, 0xd6,
    0x82, 0x19, 0xe0, 0x03, 0x6b, 0x7a, 0x0b, 0x37
};

static const unsigned char message[] = "Ladies and Gentlemen of the class of '99: If I could offer you only one tip for the future, sunscreen would be it.";

#ifdef ROBUST_VERIFICATION
// Expected ciphertext from test case
static const unsigned char expected_ciphertext[] = {
    0x82, 0x41, 0x3b, 0x42, 0x27, 0xb2, 0x7b, 0xfe,
    0xd3, 0x0e, 0x42, 0x50, 0x8a, 0x87, 0x7d, 0x73,
    0xa0, 0xf9, 0xe4, 0xd5, 0x8a, 0x74, 0xa8, 0x53,
    0xc1, 0x2e, 0xc4, 0x13, 0x26, 0xd3, 0xec, 0xdc
};
#endif

int entry(int repeat) {
    unsigned char ciphertext[sizeof(message)];
    unsigned char decrypted[sizeof(message)];
    int ret;
    int i, j;

    for (i = 0; i < repeat; i++) {
        // Test 1: Encrypt message
        ret = crypto_stream_chacha20_xor(ciphertext, message, sizeof(message), nonce, key);
        if (ret != 0) {
            return -1;
        }

        // Test 2: Decrypt message
        ret = crypto_stream_chacha20_xor(decrypted, ciphertext, sizeof(message), nonce, key);
        if (ret != 0) {
            return -2;
        }
#ifdef ROBUST_VERIFICATION
        // Verify decryption
        for (j = 0; j < sizeof(message); j++) {
            if (decrypted[j] != message[j]) {
                return -3;
            }
        }

        // Verify ciphertext matches expected
        for (j = 0; j < sizeof(expected_ciphertext); j++) {
            if (ciphertext[j] != expected_ciphertext[j]) {
                return -4;
            }
        }
#endif
    }

    return 1234567789;
} 