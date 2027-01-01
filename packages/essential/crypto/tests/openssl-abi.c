/* Compile on the documented target against the actual installed OpenSSL headers.
 * No implementation or private OpenSSL declarations are copied. */
#include <stddef.h>
#include <stdint.h>
#include <openssl/sha.h>
#include <openssl/evp.h>
#include <openssl/hmac.h>
#include <openssl/rand.h>
#include <openssl/crypto.h>

_Static_assert(sizeof(size_t) == sizeof(uint64_t), "Train size_t mapping");
_Static_assert(sizeof(unsigned int) == sizeof(uint32_t), "Train unsigned int mapping");
_Static_assert(sizeof(int) == sizeof(int32_t), "Train int mapping");
_Static_assert(SHA256_DIGEST_LENGTH == 32, "digest buffer");
int main(void) {
    unsigned char *(*sha)(const unsigned char *, size_t, unsigned char *) = SHA256;
    const EVP_MD *(*evp)(void) = EVP_sha256;
    unsigned char *(*hmac)(const EVP_MD *, const void *, int, const unsigned char *,
        size_t, unsigned char *, unsigned int *) = HMAC;
    int (*random)(unsigned char *, int) = RAND_priv_bytes;
    int (*cmp)(const void *, const void *, size_t) = CRYPTO_memcmp;
    void (*cleanse)(void *, size_t) = OPENSSL_cleanse;
    unsigned char data[] = {97,98,99}, digest[32], tag[32], entropy[32];
    unsigned int len = 0;
    if (!sha(data, sizeof(data), digest) || digest[0] != 186) return 1;
    if (!hmac(evp(), data, sizeof(data), data, sizeof(data), tag, &len) || len != 32) return 2;
    if (cmp(tag, tag, len) != 0 || random(entropy, sizeof(entropy)) != 1) return 3;
    cleanse(digest, sizeof(digest)); cleanse(tag, sizeof(tag)); cleanse(entropy, sizeof(entropy));
    return 0;
}
