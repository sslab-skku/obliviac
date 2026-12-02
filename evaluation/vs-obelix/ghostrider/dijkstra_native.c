#include "native_runtime.c"

#define INPUT_SIZE $INPUT_SIZE

$SOURCE_COMMENT
$DATA_DECLS

static int ${SYMBOL}_vis[INPUT_SIZE] = {0};
static int ${SYMBOL}_dis[INPUT_SIZE] = {0};

__attribute__((noinline)) int $SYMBOL(int n, int s, int t, int e[][INPUT_SIZE])
{
    for (int i = 0; i < n; ++i) {
        ${SYMBOL}_vis[i] = 0;
        ${SYMBOL}_dis[i] = e[s][i];
    }
    ${SYMBOL}_vis[s] = 1;
    for (int i = 0; i < n - 1; ++i) {
        int bestj = -1;
        int bestd = 1073741823;
        for (int j = 0; j < n; ++j) {
            if (!${SYMBOL}_vis[j] && ${SYMBOL}_dis[j] < bestd) {
                bestd = ${SYMBOL}_dis[j];
                bestj = j;
            }
        }
        ${SYMBOL}_vis[bestj] = 1;
        for (int j = 0; j < n; ++j) {
            int nd = ${SYMBOL}_dis[bestj] + e[bestj][j];
            if (!${SYMBOL}_vis[j] && nd < ${SYMBOL}_dis[j]) {
                ${SYMBOL}_dis[j] = nd;
            }
        }
    }
    return ${SYMBOL}_dis[t];
}

GHOSTRIDER_NATIVE_ENTRY_ATTR int entry(int repeat)
{
    int res = 0;
    for (int r = 0; r < repeat; r++) {
        res ^= $SYMBOL(INPUT_SIZE, 0, INPUT_SIZE - 1, in);
    }
    return res;
}

GHOSTRIDER_NATIVE_DEFINE_MAIN()
