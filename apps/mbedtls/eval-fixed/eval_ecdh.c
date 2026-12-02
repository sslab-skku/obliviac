#include <mbedtls/ecdh.h>
#include "myrand.h"
#include "mbedtls_apps/common_types.h"

// #include "eval_crypto.hpp"

extern u8 out[256]= {0};
extern u8 key[32]= {0};

int entry(u32 repeat) {
  int result = 0;

  mbedtls_ecp_group grp;
  mbedtls_ecp_group_init(&grp);
  mbedtls_ecp_group_load(&grp, MBEDTLS_ECP_DP_CURVE25519);

  // Generate new remote public key
  mbedtls_mpi theirD;
  mbedtls_ecp_point theirQ;
  mbedtls_mpi_init(&theirD);
  mbedtls_ecp_point_init(&theirQ);
  mbedtls_ecdh_gen_public(&grp, &theirD, &theirQ, myrand, NULL);
  // return 0;

  mbedtls_mpi ourD;
  mbedtls_mpi secret;
  size_t secretLen;

  for (u32 i = 0; i < repeat; i++) {
    mbedtls_mpi_init(&ourD);
    result = mbedtls_mpi_read_binary(&ourD, key, 32);
    if (result < 0)
      return result;

    mbedtls_mpi_init(&secret);
    result = mbedtls_ecdh_compute_shared(&grp, &secret, &theirQ, &ourD, myrand,
                                         NULL);
    if (result < 0)
      return result;

    secretLen = mbedtls_mpi_size(&secret);
    mbedtls_mpi_write_binary(&secret, out, secretLen);
  }

  return 0;
}
