#include <sodium.h>
#include "libsodium_eval_common.h"

// TODO_VERIFICATION

// Fixed test vectors
static const unsigned char key[16] = {
    0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07,
    0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f
};

#ifdef ROBUST_VERIFICATION
// Expected hash for 1-byte input
static const unsigned char expected_hash[8] = {
    0x31, 0x0e, 0x0e, 0xdd, 0x47, 0xdb, 0x6f, 0x72
};
#endif

int entry(int repeat) {
    unsigned char in[1] = {0x00};
    unsigned char out[8];
    int i;

    for (i = 0; i < repeat; i++) {
        // Test 1: Basic hashing
        if (crypto_shorthash_siphash24(out, in, sizeof(in), key) != 0) {
            return -1;
        }

#ifdef ROBUST_VERIFICATION
        // Verify the hash
        for (i = 0; i < 8; i++) {
            if (out[i] != expected_hash[i]) {
                return -2;
            }
        }
#endif
    }

    return 1234567789;
} 