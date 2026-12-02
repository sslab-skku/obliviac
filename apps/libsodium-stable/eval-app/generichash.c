#include <sodium.h>
#include "libsodium_eval_common.h"

// TODO_VERIFICATION

// Fixed test vectors
static const unsigned char input[64] = {
    0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
    0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f,
    0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17,
    0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f,
    0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27,
    0x28, 0x29, 0x2a, 0x2b, 0x2c, 0x2d, 0x2e, 0x2f,
    0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37,
    0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x3d, 0x3e, 0x3f
};

static const unsigned char key[crypto_generichash_KEYBYTES] = {
    0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
    0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f,
    0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17,
    0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f
};

#ifdef ROBUST_VERIFICATION
// Expected hash from generichash.exp
static const unsigned char expected_hash[crypto_generichash_BYTES] = {
    0x2f, 0xc6, 0xe6, 0x9f, 0xa2, 0x6a, 0x89, 0xa5,
    0xed, 0x26, 0x90, 0x92, 0xcb, 0x9b, 0x2a, 0x44,
    0x9a, 0x44, 0x09, 0xa7, 0xa4, 0x40, 0x11, 0xee,
    0xca, 0xd1, 0x3d, 0x7c, 0x4b, 0x04, 0x56, 0x60
};
#endif

int entry(int repeat) {
    unsigned char hash[crypto_generichash_BYTES];
    crypto_generichash_state state;
    int i;

    for (int i = 0; i < repeat; i++) {
        // Test 1: Single-part interface
        if (crypto_generichash(hash, sizeof(hash), input, sizeof(input), key, sizeof(key)) != 0) {
            return -1;
        }
#ifdef ROBUST_VERIFICATION

        // Compare output with expected hash
        for (i = 0; i < sizeof(hash); i++) {
            if (hash[i] != expected_hash[i]) {
                return -2;
            }
        }
#endif
        // Test 2: Multi-part interface
        if (crypto_generichash_init(&state, key, sizeof(key), sizeof(hash)) != 0) {
            return -3;
        }

        // Process input in two parts
        if (crypto_generichash_update(&state, input, 32) != 0) {
            return -4;
        }
        if (crypto_generichash_update(&state, input + 32, 32) != 0) {
            return -5;
        }

        if (crypto_generichash_final(&state, hash, sizeof(hash)) != 0) {
            return -6;
        }
#ifdef ROBUST_VERIFICATION
        // Compare output with expected hash
        for (i = 0; i < sizeof(hash); i++) {
            if (hash[i] != expected_hash[i]) {
                return -7;
            }
        }

    // Test 3: Test with null key
    if (crypto_generichash(hash, sizeof hash, input, sizeof input, NULL, 0) != 0) {
        return -8;
    }
#endif
    }

    // All tests passed
    return 1234567789;
} 