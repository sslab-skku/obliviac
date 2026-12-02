#include <sodium.h>
#include "libsodium_eval_common.h"


// Fixed test vectors from onetimeauth.c
static const unsigned char key[crypto_onetimeauth_KEYBYTES] = {
    0xee, 0xa6, 0xa7, 0x25, 0x1c, 0x1e, 0x72, 0x91, 0x6d, 0x11, 0xc2,
    0xcb, 0x21, 0x4d, 0x3c, 0x25, 0x25, 0x39, 0x12, 0x1d, 0x8e, 0x23,
    0x4e, 0x65, 0x2d, 0x65, 0x1f, 0xa4, 0xc8, 0xcf, 0xf8, 0x80
};

static const unsigned char message[131] = {
    0x8e, 0x99, 0x3b, 0x9f, 0x48, 0x68, 0x12, 0x73, 0xc2, 0x96, 0x50, 0xba,
    0x32, 0xfc, 0x76, 0xce, 0x48, 0x33, 0x2e, 0xa7, 0x16, 0x4d, 0x96, 0xa4,
    0x47, 0x6f, 0xb8, 0xc5, 0x31, 0xa1, 0x18, 0x6a, 0xc0, 0xdf, 0xc1, 0x7c,
    0x98, 0xdc, 0xe8, 0x7b, 0x4d, 0xa7, 0xf0, 0x11, 0xec, 0x48, 0xc9, 0x72,
    0x71, 0xd2, 0xc2, 0x0f, 0x9b, 0x92, 0x8f, 0xe2, 0x27, 0x0d, 0x6f, 0xb8,
    0x63, 0xd5, 0x17, 0x38, 0xb4, 0x8e, 0xee, 0xe3, 0x14, 0xa7, 0xcc, 0x8a,
    0xb9, 0x32, 0x16, 0x45, 0x48, 0xe5, 0x26, 0xae, 0x90, 0x22, 0x43, 0x68,
    0x51, 0x7a, 0xcf, 0xea, 0xbd, 0x6b, 0xb3, 0x73, 0x2b, 0xc0, 0xe9, 0xda,
    0x99, 0x83, 0x2b, 0x61, 0xca, 0x01, 0xb6, 0xde, 0x56, 0x24, 0x4a, 0x9e,
    0x88, 0xd5, 0xf9, 0xb3, 0x79, 0x73, 0xf6, 0x22, 0xa4, 0x3d, 0x14, 0xa6,
    0x59, 0x9b, 0x1f, 0x65, 0x4c, 0xb4, 0x5a, 0x74, 0xe3, 0x55, 0xa5
};

#ifdef ROBUST_VERIFICATION
// Expected authentication tag from onetimeauth.exp
static const unsigned char expected_tag[crypto_onetimeauth_BYTES] = {
    0xf3, 0xff, 0xc7, 0x70, 0x3f, 0x94, 0x00, 0xe5,
    0x2a, 0x7d, 0xfb, 0x4b, 0x3d, 0x33, 0x05, 0xd9
};
#endif
int entry(int repeat) {
    unsigned char tag[crypto_onetimeauth_BYTES];
    crypto_onetimeauth_state state;
    int i;

    // Test 1: Single-part authentication
    crypto_onetimeauth(tag, message, sizeof message, key);
#ifdef ROBUST_VERIFICATION
    // Verify the tag
    for (i = 0; i < crypto_onetimeauth_BYTES; i++) {
        if (tag[i] != expected_tag[i]) {
            return -1;
        }
    }
#endif
    // Test 2: Multi-part authentication
    crypto_onetimeauth_init(&state, key);
    crypto_onetimeauth_update(&state, message, 100);
    crypto_onetimeauth_update(&state, message + 100, 31);
    crypto_onetimeauth_final(&state, tag);

#ifdef ROBUST_VERIFICATION
    // Verify the tag
    for (i = 0; i < crypto_onetimeauth_BYTES; i++) {
        if (tag[i] != expected_tag[i]) {
            return -2;
        }
    }
#endif
    // Test 3: Verify full message (should succeed)
    if (crypto_onetimeauth_verify(tag, message, sizeof message, key) != 0) {
        return -3;
    }
#ifdef ROBUST_VERIFICATION
    // Test 4: Verify with invalid tag (should fail)
    tag[0] ^= 1; // Modify first byte of tag
    if (crypto_onetimeauth_verify(tag, message, sizeof message, key) == 0) {
        return -4;
    }

    // Test 5: Verify with empty message (should fail - tag was generated for full message)
    if (crypto_onetimeauth_verify(expected_tag, message, 0, key) == 0) {
        return -5;
    }

    // Test 6: Verify with partial message (should fail)
    if (crypto_onetimeauth_verify(expected_tag, message, 100, key) == 0) {
        return -6;
    }

    // Test 7: Verify with modified message (should fail)
    unsigned char modified_message[131];
    for (i = 0; i < sizeof message; i++) {
        modified_message[i] = message[i];
    }
    modified_message[0] ^= 1; // Modify first byte of message
    if (crypto_onetimeauth_verify(expected_tag, modified_message, sizeof message, key) == 0) {
        return -7;
    }
    // Test 8: Verify with different key (should fail)
    unsigned char different_key[crypto_onetimeauth_KEYBYTES];
    for (i = 0; i < crypto_onetimeauth_KEYBYTES; i++) {
        different_key[i] = key[i];
    }
    different_key[0] ^= 1; // Modify first byte of key
    if (crypto_onetimeauth_verify(expected_tag, message, sizeof message, different_key) == 0) {
        return -8;
    }
#endif

    return 1234567789;
} 