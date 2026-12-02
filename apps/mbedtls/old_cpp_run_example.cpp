#pragma once
#include "WasmEvaluator.hpp"
#include "mbedtls_apps/common_types.h"
#include "nlohmann/json.hpp"
#include "xM3Runtime.hpp"
#include <bench_utils.h>
#include <catch2/benchmark/catch_benchmark.hpp>
#include <catch2/catch_get_random_seed.hpp>
#include <catch2/catch_message.hpp>
#include <catch2/catch_test_macros.hpp>
#include <eval_crypto.hpp>
#include <mbedtls/error.h>

using nlohmann::ordered_json;

template<typename BufArgs>
class MbedtlsEvaluator: public WasmEvaluator<BufArgs> {
  public:
    u32 repeat = 1;
    int check_mbedtls_ret(int ret) {
        if (ret) {
            throw "Mbedtls error: " + get_mbedtls_error(ret);
        }
        return ret;
    }

    virtual int validate_wasm() {
        int ret_native = this->call_native();
        int ret_wasm = this->call_wasm();
        try {
            check_mbedtls_ret(ret_native);
            check_mbedtls_ret(ret_wasm);
        } catch (const char *msg) {
            std::cout << msg << std::endl;
            return false;
        }
        if (this->checkWasmNativeMatch() == false) {
            return false;
        }
        return true;
    }

    virtual ordered_json measure_json() {
        ordered_json j;
        ordered_json j0 = WasmEvaluator<BufArgs>::measure_json();
        j["wasm_file"] = this->wasm_bin_path;
        j["repeat"] = this->repeat;
        j.update(j0);
        return j;
    }

    string get_mbedtls_error(int ret) {
        char buf[1024];
        mbedtls_strerror(ret, buf, sizeof(buf));
        return string(buf);
    }
};

struct base64_buf_t {
    u8 arr[64];
    u8 out1[1024];
    u8 out2[1024];
};
class Base64Evaluator : public MbedtlsEvaluator<base64_buf_t> {

  public:
    Base64Evaluator(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_base64.wasm";
        initRuntime();
        repeat = _repeat;
    }

    virtual int call_native() override{
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = sizeof(buf->arr);
        auto a2 = sizeof(buf->out1);
        auto a3 = na_ptr(buf->arr);
        auto a4 = na_ptr(buf->out1);
        auto a5 = na_ptr(buf->out2);
        return eval_base64(a0, a1, a2, a3, a4, a5);
    }
    virtual int call_wasm() override {
        auto* buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = sizeof(buf->arr);
        auto a2 = sizeof(buf->out1);
        auto a3 = wa_ptr(buf->arr);
        auto a4 = wa_ptr(buf->out1);
        auto a5 = wa_ptr(buf->out2);
        return m3rt->call_args("eval_base64", {a0, a1, a2, a3, a4, a5});
    }
};

struct rsa_buf_t {
    u8 sig[64];
};
class RsaEvaluator : public MbedtlsEvaluator<rsa_buf_t> {
  public:
    RsaEvaluator(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_rsa.wasm";
        initRuntime();
        repeat = _repeat;
    }

    virtual int call_native() override {
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = na_ptr(buf->sig);
        return eval_rsa(a0, a1);
    }
    virtual int call_wasm() override {
        auto* buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = wa_ptr(buf->sig);
        return m3rt->call_args("eval_rsa", {a0, a1});
    }
};

struct rsaPubPriv_buf_t {
    u8 buf[2048];
    u8 out[2048];
};
class RsaPubPrivEval : public MbedtlsEvaluator<rsaPubPriv_buf_t> {
  public:
    RsaPubPrivEval(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_rsa_pub_priv.wasm";
        initRuntime();
        repeat = _repeat;
    }

    virtual int call_native() override {
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = na_ptr(buf->buf);
        auto a2 = na_ptr(buf->out);
        return eval_rsa_pub_priv(a0, a1, a2);
    }
    virtual int call_wasm() override {
        auto *buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = wa_ptr(buf->buf);
        auto a2 = wa_ptr(buf->out);
        return m3rt->call_args("eval_rsa_pub_priv", {a0, a1, a2});
    }
};

static uint8_t ecdhOurD_example[] = {
    0x49, 0x6b, 0xd0, 0xa7, 0xd4, 0xc5, 0xda, 0x01, 0x54, 0xe3, 0xa9,
    0x91, 0x5d, 0xda, 0x43, 0xfd, 0xd5, 0x87, 0x67, 0x05, 0xb1, 0x6c,
    0xd8, 0x21, 0x19, 0xc2, 0x81, 0x2e, 0x83, 0x61, 0x15, 0xf8};

struct ecdh_buf_t {
    u8 sbuf[256];
    u8 ourD[32];
};
class EcdhEvaluator : public MbedtlsEvaluator<ecdh_buf_t> {
  public:
    EcdhEvaluator(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_ecdh.wasm";
        initRuntime();
        init_bufs();
        repeat = _repeat;
    }
    void init_bufs(){
        memcpy(buf_wasm->ourD, ecdhOurD_example, sizeof(ecdhOurD_example));
        memcpy(buf_native->ourD, ecdhOurD_example, sizeof(ecdhOurD_example));
    }

    virtual int call_native() override {
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = na_ptr(buf->sbuf);
        auto a2 = na_ptr(buf->ourD);
        return eval_ecdh(a0, a1, a2);
    }
    virtual int call_wasm() override {
        auto *buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = wa_ptr(buf->sbuf);
        auto a2 = wa_ptr(buf->ourD);
        return m3rt->call_args("eval_ecdh", {a0, a1, a2});
    }
};

struct chacha20_buf_t {
    u8 cipher[32];
    u8 tag[16];
};
class ChaCha20Eval : public MbedtlsEvaluator<chacha20_buf_t> {
  public:
    ChaCha20Eval(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_chacha20.wasm";
        initRuntime();
        // init_bufs();
        repeat = _repeat;
    }
    void init_bufs(){
        // memcpy(buf_wasm->cipher, ecdhOurD_example, sizeof(ecdhOurD_example));
        // memcpy(buf_native->tag, ecdhOurD_example, sizeof(ecdhOurD_example));
    }

    virtual int call_native() override {
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = na_ptr(buf->cipher);
        auto a2 = na_ptr(buf->tag);
        return eval_chacha20(a0, a1, a2);
    }
    virtual int call_wasm() override {
        auto *buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = wa_ptr(buf->cipher);
        auto a2 = wa_ptr(buf->tag);
        return m3rt->call_args("eval_chacha20", {a0, a1, a2});
    }
};

struct md5_buf_t {
    u8 in[32];
    u8 md5_out[16];
};
class Md5Eval : public MbedtlsEvaluator<md5_buf_t> {
  public:
    Md5Eval(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_md5.wasm";
        initRuntime();
        // init_bufs();
        repeat = _repeat;
    }
    void init_bufs(){
        // memcpy(buf_wasm->cipher, ecdhOurD_example, sizeof(ecdhOurD_example));
        // memcpy(buf_native->tag, ecdhOurD_example, sizeof(ecdhOurD_example));
    }

    virtual int call_native() override {
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = na_ptr(buf->in);
        auto a2 = sizeof(buf->in);
        auto a3 = na_ptr(buf->md5_out);
        return eval_md5(a0, a1, a2, a3);
    }
    virtual int call_wasm() override {
        auto *buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = wa_ptr(buf->in);
        auto a2 = sizeof(buf->in);
        auto a3 = wa_ptr(buf->md5_out);
        return m3rt->call_args("eval_md5", {a0, a1, a2, a3});
    }
};

struct ase_buf_t {
    u8 in[16];
    u8 key[16];
    u8 out[16];
};
class AESEval : public MbedtlsEvaluator<ase_buf_t> {
  public:
    AESEval(u32 _repeat = 1) : MbedtlsEvaluator() {
        wasm_bin_path = MBEDTLS_BIN_DIR "/eval_aes.wasm";
        initRuntime();
        // init_bufs();
        repeat = _repeat;
    }
    void init_bufs(){
        // memcpy(buf_wasm->cipher, ecdhOurD_example, sizeof(ecdhOurD_example));
        // memcpy(buf_native->tag, ecdhOurD_example, sizeof(ecdhOurD_example));
    }

    virtual int call_native() override {
        auto *buf = buf_native;
        auto a0 = repeat;
        auto a1 = na_ptr(buf->in);
        auto a2 = na_ptr(buf->key);
        auto a3 = na_ptr(buf->out);
        return eval_aes(a0, a1, a2, a3);
    }
    virtual int call_wasm() override {
        auto *buf = buf_wasm;
        auto a0 = repeat;
        auto a1 = wa_ptr(buf->in);
        auto a2 = wa_ptr(buf->key);
        auto a3 = wa_ptr(buf->out);
        return m3rt->call_args("eval_aes", {a0, a1, a2, a3});
    }
};