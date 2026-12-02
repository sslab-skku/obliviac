#include "myrand.h"
#include "mbedtls/rsa.h"

// #define TMP_BUFSIZE 1024
// #define BUFSIZE 1024

#if defined(MBEDTLS_RSA_NO_CRT)
#error "MBEDTLS_RSA_NO_CRT is defined"
#endif

extern uint8_t buf[2048] = {0};
extern uint8_t out[2048] = {0};

int entry(int repeat) {
  int i = 0;
  int keysize = 2048; // or 4096
  int ret=0;

  mbedtls_rsa_context rsa;


  mbedtls_rsa_init(&rsa);


  mbedtls_rsa_gen_key(&rsa, myrand, NULL, keysize, 65537);


  for (int i = 0; i < repeat; i++) {
    buf[0]=0;
    ret = mbedtls_rsa_public(&rsa, buf, buf);
    if(!ret) return ret;
  }


  for (int i = 0; i < repeat; i++) {
    buf[0]=0;
    ret = mbedtls_rsa_private(&rsa, myrand, NULL, buf, buf);
    if(!ret) return ret;
  }

  mbedtls_rsa_free(&rsa);
  return 0;
}