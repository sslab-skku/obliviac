#include <sodium.h>
#include "libsodium_eval_common.h"

// Fixed test inputs
static const unsigned char binary_input[16] = {
    0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
    0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10};

#ifdef ROBUST_VERIFICATION
// Expected base64 output (22 bytes without null terminator)
static const char expected_base64[22] = {
    'A', 'Q', 'I', 'D', 'B', 'A', 'U', 'G',
    'B', 'w', 'g', 'J', 'C', 'g', 's', 'M',
    'D', 'Q', '4', 'P', 'E', 'A'};
#endif

int entry(int repeat)
{
    char base64_output[32];  // 22 bytes + null terminator
    unsigned char binary_output[32];
    size_t bin_len;
    const char *end_ptr;
    int ret;
    size_t i;

    for (int i = 0; i < repeat; i++)
    {
        // Test 1: Binary to base64 conversion
        ret = sodium_bin2base64(base64_output, sizeof(base64_output), binary_input, sizeof(binary_input),
                                sodium_base64_VARIANT_ORIGINAL);
        if (ret == NULL)
        {
            return -1;  // Conversion failed
        }

#ifdef ROBUST_VERIFICATION
        // Compare base64 output byte by byte
        for (i = 0; i < sizeof(expected_base64); i++)
        {
            if (base64_output[i] != expected_base64[i])
            {
                return -2;  // Base64 output doesn't match expected
            }
        }
#endif

        // Test 2: Base64 to binary conversion
        ret = sodium_base642bin(binary_output, sizeof(binary_output), base64_output, sizeof(base64_output),
                                NULL, &bin_len, &end_ptr, sodium_base64_VARIANT_ORIGINAL);
        if (ret != 0)
        {
            return -3;  // Conversion failed
        }
        if (bin_len != sizeof(binary_input))
        {
            return -4;  // Wrong output length
        }

#ifdef ROBUST_VERIFICATION
        // Compare binary output
        for (i = 0; i < sizeof(binary_input); i++)
        {
            if (binary_output[i] != binary_input[i])
            {
                return -5;  // Binary output doesn't match input
            }
        }
#endif
    }

    return 1234567789;
}