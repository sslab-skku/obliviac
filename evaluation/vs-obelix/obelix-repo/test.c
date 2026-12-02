#include <stdio.h>
#include <immintrin.h>

int main() {
    unsigned long long result = 0ULL;

    // most real use-cases should loop until rc != 0
    int rc = _rdrand64_step (&result);

    printf("%i %llu", rc, result);

    return (rc != 1);
}