#include <sodium.h>
#include "libsodium_eval_common.h"
// Fixed test inputs
static const unsigned char binary_input[16] = {
    0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
    0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10};

#ifdef ROBUST_VERIFICATION
// Expected hex output (32 bytes without null terminator)
static const char expected_hex[32] = {
    '0', '1', '0', '2', '0', '3', '0', '4',
    '0', '5', '0', '6', '0', '7', '0', '8',
    '0', '9', '0', 'a', '0', 'b', '0', 'c',
    '0', 'd', '0', 'e', '0', 'f', '1', '0'};
#endif

int entry(int repeat)
{
    char hex_output[33];  // 32 bytes + null terminator
    unsigned char binary_output[16];
    size_t bin_len;
    const char *end_ptr;
    int ret;
    size_t i;

    for (int i = 0; i < repeat; i++)
    {
        // Test 1: Binary to hex conversion
        ret = sodium_bin2hex(hex_output, sizeof(hex_output), binary_input, sizeof(binary_input));
        if (ret == NULL)
        {
            return -1; // Conversion failed
        }
#ifdef ROBUST_VERIFICATION
        // Compare hex output byte by byte
        for (i = 0; i < sizeof(expected_hex); i++)
        {
            if (hex_output[i] != expected_hex[i])
            {
                return -2; // Hex output doesn't match expected
            }
        }
#endif

        // Test 2: Hex to binary conversion
        ret = sodium_hex2bin(binary_output, sizeof(binary_output), hex_output, sizeof(hex_output),
                             NULL, &bin_len, &end_ptr);
        if (ret != 0)
        {
            return -3; // Conversion failed
        }
        if (bin_len != sizeof(binary_input))
        {
            return -4; // Wrong output length
        }

#ifdef ROBUST_VERIFICATION
        // Compare binary output
        for (i = 0; i < sizeof(binary_input); i++)
        {
            if (binary_output[i] != binary_input[i])
            {
                return -5; // Binary output doesn't match input
            }
        }
#endif
    }
    return 1234567789;
}
