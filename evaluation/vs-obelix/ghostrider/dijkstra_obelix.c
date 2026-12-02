static int ${SYMBOL}_vis[$INPUT_SIZE] = {0};
static int ${SYMBOL}_dis[$INPUT_SIZE] = {0};

[[clang::obelix]] int $SYMBOL(int n, int s, int t, int e[][$INPUT_SIZE])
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
            int candidate = ${SYMBOL}_dis[j];
            volatile unsigned take = (unsigned)((!${SYMBOL}_vis[j]) && (candidate < bestd));
            bestd = ghostrider_select_int(bestd, candidate, take);
            bestj = ghostrider_select_int(bestj, j, take);
        }
        ${SYMBOL}_vis[bestj] = 1;
        for (int j = 0; j < n; ++j) {
            int nd = ${SYMBOL}_dis[bestj] + e[bestj][j];
            volatile unsigned take = (unsigned)((!${SYMBOL}_vis[j]) && (nd < ${SYMBOL}_dis[j]));
            ${SYMBOL}_dis[j] = ghostrider_select_int(${SYMBOL}_dis[j], nd, take);
        }
    }
    return ${SYMBOL}_dis[t];
}
