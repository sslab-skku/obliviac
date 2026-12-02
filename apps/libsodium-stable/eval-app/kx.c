#include <sodium.h>
#include "libsodium_eval_common.h"

// TODO_VERIFICATION

// Test vectors from original test case
static const unsigned char small_order_p[32] = {
    0xe0, 0xeb, 0x7a, 0x7c, 0x3b, 0x41, 0xb8, 0xae, 0x16, 0x56, 0xe3,
    0xfa, 0xf1, 0x9f, 0xc4, 0x6a, 0xda, 0x09, 0x8d, 0xeb, 0x9c, 0x32,
    0xb1, 0xfd, 0x86, 0x62, 0x05, 0x16, 0x5f, 0x49, 0xb8, 0x00
};

#ifdef ROBUST_VERIFICATION
// Expected results from kx.exp
static const unsigned char expected_client_pk[32] = {
    0x0e, 0x02, 0x16, 0x22, 0x3f, 0x14, 0x71, 0x43,
    0xd3, 0x26, 0x15, 0xa9, 0x11, 0x89, 0xc2, 0x88,
    0xc1, 0x72, 0x8c, 0xba, 0x3c, 0xc5, 0xf9, 0xf6,
    0x21, 0xb1, 0x02, 0x6e, 0x03, 0xd8, 0x31, 0x29
};

static const unsigned char expected_client_sk[32] = {
    0xcb, 0x2f, 0x51, 0x60, 0xfc, 0x1f, 0x7e, 0x05,
    0xa5, 0x5e, 0xf4, 0x9d, 0x34, 0x0b, 0x48, 0xda,
    0x2e, 0x5a, 0x78, 0x09, 0x9d, 0x53, 0x39, 0x33,
    0x51, 0xcd, 0x57, 0x9d, 0xd4, 0x25, 0x03, 0xd6
};

static const unsigned char expected_server_rx[32] = {
    0x62, 0xc8, 0xf4, 0xfa, 0x81, 0x80, 0x0a, 0xbd,
    0x05, 0x77, 0xd9, 0x99, 0x18, 0xd1, 0x29, 0xb6,
    0x5d, 0xeb, 0x78, 0x9a, 0xf8, 0xc8, 0x35, 0x1f,
    0x39, 0x1f, 0xeb, 0x0c, 0xbf, 0x23, 0x86, 0x04
};

static const unsigned char expected_server_tx[32] = {
    0x74, 0x95, 0x19, 0xc6, 0x80, 0x59, 0xbc, 0xe6,
    0x9f, 0x7c, 0xfc, 0xc7, 0xb3, 0x87, 0xa3, 0xde,
    0x1a, 0x1e, 0x82, 0x37, 0xd1, 0x10, 0x99, 0x13,
    0x23, 0xbf, 0x62, 0x87, 0x01, 0x15, 0x73, 0x1a
};
#endif

int entry(int repeat) {
    unsigned char seed[32];
    unsigned char client_pk[32];
    unsigned char client_sk[32];
    unsigned char client_rx[32];
    unsigned char client_tx[32];
    unsigned char server_pk[32];
    unsigned char server_sk[32];
    unsigned char server_rx[32];
    unsigned char server_tx[32];
    int ret;
    int i;

    for (i = 0; i < repeat; i++) {
        // Initialize seed
        for (i = 0; i < 32; i++) {
            seed[i] = (unsigned char) i;
        }

        // Test 1: Generate client keypair from seed
        ret = crypto_kx_seed_keypair(client_pk, client_sk, seed);
        if (ret != 0) {
            return -1;
        }

        // Test 2: Generate server keypair
        ret = crypto_kx_keypair(server_pk, server_sk);
        if (ret != 0) {
            return -2;
        }

        // Test 3: Client session keys with small order point (should fail)
        ret = crypto_kx_client_session_keys(client_rx, client_tx,
                                          client_pk, client_sk,
                                          small_order_p);
        if (ret != -1) {
            return -3;
        }

        // Test 4: Client session keys with valid server public key
        ret = crypto_kx_client_session_keys(client_rx, client_tx,
                                          client_pk, client_sk,
                                          server_pk);
        if (ret != 0) {
            return -4;
        }

        // Test 5: Server session keys with small order point (should fail)
        ret = crypto_kx_server_session_keys(server_rx, server_tx,
                                          server_pk, server_sk,
                                          small_order_p);
        if (ret != -1) {
            return -5;
        }

        // Test 6: Server session keys with valid client public key
        ret = crypto_kx_server_session_keys(server_rx, server_tx,
                                          server_pk, server_sk,
                                          client_pk);
        if (ret != 0) {
            return -6;
        }

#ifdef ROBUST_VERIFICATION
        // Test 7: Verify session keys match using byte-by-byte comparison
        for (i = 0; i < 32; i++) {
            if (server_rx[i] != client_tx[i] || server_tx[i] != client_rx[i]) {
                return -7;
            }
        }

        // Verify client keypair matches expected
        for (i = 0; i < 32; i++) {
            if (client_pk[i] != expected_client_pk[i]) {
                return -8;
            }
        }
        for (i = 0; i < 32; i++) {
            if (client_sk[i] != expected_client_sk[i]) {
                return -9;
            }
        }

        // Verify server session keys match expected
        for (i = 0; i < 32; i++) {
            if (server_rx[i] != expected_server_rx[i]) {
                return -10;
            }
            if (server_tx[i] != expected_server_tx[i]) {
                return -11;
            }
        }
#endif
    }

    return 1234567789;
} 