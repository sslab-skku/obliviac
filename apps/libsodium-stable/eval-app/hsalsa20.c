#include <sodium.h>
#include "libsodium_eval_common.h"


// Test vectors from core1.c
extern const unsigned char shared1[32] = {
    0x4a, 0x5d, 0x9d, 0x5b, 0xa4, 0xce, 0x2d, 0xe1,
    0x72, 0x8e, 0x3b, 0xf4, 0x80, 0x35, 0x0f, 0x25,
    0xe0, 0x7e, 0x21, 0xc9, 0x47, 0xd1, 0x9e, 0x33,
    0x76, 0xf0, 0x9b, 0x3c, 0x1e, 0x16, 0x17, 0x42
};

// Test vectors from core2.c
extern const unsigned char firstkey[32] = {
    0x1b, 0x27, 0x55, 0x64, 0x73, 0xe9, 0x85, 0xd4,
    0x62, 0xcd, 0x51, 0x19, 0x7a, 0x9a, 0x46, 0xc7,
    0x60, 0x09, 0x54, 0x9e, 0xac, 0x64, 0x74, 0xf2,
    0x06, 0xc4, 0xee, 0x08, 0x44, 0xf6, 0x83, 0x89
};

extern const unsigned char nonceprefix[16] = {
    0x69, 0x69, 0x6e, 0xe9, 0x55, 0xb6, 0x2b, 0x73,
    0xcd, 0x62, 0xbd, 0xa8, 0x75, 0xfc, 0x73, 0xd6
};

extern const unsigned char c[16] = {
    0x65, 0x78, 0x70, 0x61, 0x6e, 0x64, 0x20, 0x33,
    0x32, 0x2d, 0x62, 0x79, 0x74, 0x65, 0x20, 0x6b
};
#ifdef ROBUST_VERIFICATION
// Expected output from core2.exp
extern const unsigned char expected_secondkey[32] = {
    0xdc, 0x90, 0x8d, 0xda, 0x0b, 0x93, 0x44, 0xa9,
    0x53, 0x62, 0x9b, 0x73, 0x38, 0x20, 0x77, 0x88,
    0x80, 0xf3, 0xce, 0xb4, 0x21, 0xbb, 0x61, 0xb9,
    0x1c, 0xbd, 0x4c, 0x3e, 0x66, 0x25, 0x6c, 0xe4
};
#endif
extern unsigned char secondkey[32] = {0};
extern unsigned char zero[32] = {0};

int entry(int repeat) {
    size_t i;

    // Test 1: Generate first key using crypto_core_hsalsa20
    if (crypto_core_hsalsa20(secondkey, zero, shared1, c) != 0) {
        return -1;  // First key generation failed
    }
#ifdef ROBUST_VERIFICATION

    // Test 2: Verify first key matches expected
    for (i = 0; i < sizeof(firstkey); i++) {
        if (secondkey[i] != firstkey[i]) {
            return -2;  // First key doesn't match expected
        }
    }
#endif

    // Test 3: Generate second key using crypto_core_hsalsa20
    if (crypto_core_hsalsa20(secondkey, nonceprefix, firstkey, c) != 0) {
        return -3;  // Second key generation failed
    }

#ifdef ROBUST_VERIFICATION
    // Test 4: Verify second key matches expected
    for (i = 0; i < sizeof(expected_secondkey); i++) {
        if (secondkey[i] != expected_secondkey[i]) {
            return -4;  // Second key doesn't match expected
        }
    }

    // Test 5: Verify constants
    if (crypto_core_hsalsa20_outputbytes() <= 0U) {
        return -5;  // Invalid output bytes
    }
    if (crypto_core_hsalsa20_inputbytes() <= 0U) {
        return -6;  // Invalid input bytes
    }
    if (crypto_core_hsalsa20_keybytes() <= 0U) {
        return -7;  // Invalid key bytes
    }
    if (crypto_core_hsalsa20_constbytes() <= 0U) {
        return -8;  // Invalid constant bytes
    }
#endif

    return 1234567789;  // All tests passed
} 