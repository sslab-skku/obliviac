#!/bin/bash

set -eu
set -x

cd "$(dirname "$0")"

gcc -o aesgcm_test aesgcm_test.c -I../src/libsodium/include -L../src/libsodium/.libs -lsodium 