#include <sodium.h>
#include "libsodium_eval_common.h"

// Fixed test vector
static const unsigned char input[] = "testing\n";

#ifdef ROBUST_VERIFICATION
// Expected hash output from hash3.exp
static const unsigned char expected_hash[crypto_hash_BYTES] = {
    0x24, 0xf9, 0x50, 0xaa, 0xc7, 0xb9, 0xea, 0x9b,
    0x3c, 0xb7, 0x28, 0x22, 0x8a, 0x0c, 0x82, 0xb6,
    0x7c, 0x39, 0xe9, 0x6b, 0x4b, 0x34, 0x47, 0x98,
    0x87, 0x0d, 0x5d, 0xae, 0xe9, 0x3e, 0x3a, 0xe5,
    0x93, 0x1b, 0xaa, 0xe8, 0xc7, 0xca, 0xcf, 0xea,
    0x4b, 0x62, 0x94, 0x52, 0xc3, 0x80, 0x26, 0xa8,
    0x1d, 0x13, 0x8b, 0xc7, 0xaa, 0xd1, 0xaf, 0x3e,
    0xf7, 0xbf, 0xd5, 0xec, 0x64, 0x6d, 0x6c, 0x28};
#endif
int entry(int repeat)
{
    unsigned char hash[crypto_hash_BYTES];
    int i;

    for (int i = 0; i < repeat; i++)
    {
        // Test 1: Basic hash computation
        if (crypto_hash(hash, input, sizeof input - 1) != 0)
        {
            return -1;
        }
#ifdef ROBUST_VERIFICATION
        // Compare output with expected hash
        for (i = 0; i < crypto_hash_BYTES; i++)
        {
            if (hash[i] != expected_hash[i])
            {
                return -2;
            }
        }

        // Test 2: Test with empty input
        if (crypto_hash(hash, "", 0) != 0)
        {
            return -3;
        }
#endif
    }
    // All tests passed
    return 1234567789;
}