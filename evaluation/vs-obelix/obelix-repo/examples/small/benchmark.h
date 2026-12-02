#pragma once

#define _POSIX_C_SOURCE 199309L

#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

#include <time.h>
#define CLOCK CLOCK_MONOTONIC

#define OBELIX(name) name##__obelix

#define _OBELIX_EVAL_FN(name, len) name##len##__obelix
#define OBELIX_EVAL_FN(name, len) _OBELIX_EVAL_FN(name, len)

#define _NATIVE_EVAL_FN(name, len) name##len
#define NATIVE_EVAL_FN(name, len) _NATIVE_EVAL_FN(name, len)

#define MEASUREMENT_BASELINE_START(ROUNDS) _MEASUREMENT_BASELINE_START(ROUNDS)

#define _MEASUREMENT_BASELINE_START(ROUNDS) \
    struct timespec timeStart, timeEnd;    \
    int rounds = ROUNDS;                   \
    clock_gettime(CLOCK, &timeStart);      \
    for(int r = 0; r < rounds; ++r)         

#define MEASUREMENT_BASELINE_END()                                                                                            \
    clock_gettime(CLOCK, &timeEnd);                                                                                           \
    int64_t baselineDuration = (timeEnd.tv_sec - timeStart.tv_sec) * 1000000 + (timeEnd.tv_nsec - timeStart.tv_nsec) / 1000;  \
    fprintf(stderr, "Time: %*ld ms -> %*.3f us / round\n\n", 9, baselineDuration / 1000, 9, baselineDuration / (double)rounds);

#define MEASUREMENT_INSTRUMENTED_START()     \
    fprintf(stderr, "\n-------------------------\n"); \
    clock_gettime(CLOCK, &timeStart);        \
    for(int r = 0; r < rounds; ++r)

#define MEASUREMENT_INSTRUMENTED_END()                                                                                                \
    clock_gettime(CLOCK, &timeEnd);                                                                                                   \
    int64_t instrumentedDuration = (timeEnd.tv_sec - timeStart.tv_sec) * 1000000 + (timeEnd.tv_nsec - timeStart.tv_nsec) / 1000;      \
    fprintf(stderr, "Time: %*ld ms -> %*.3f us / round\n", 9, instrumentedDuration / 1000, 9, instrumentedDuration / (double)rounds); \
    fprintf(stderr, "  ---> Overhead: %4.1f\n", (double)instrumentedDuration / baselineDuration);                                     \
    printf("%d %ld %ld %4.1f\n\n", rounds, baselineDuration, instrumentedDuration, (double)instrumentedDuration / baselineDuration);

__attribute__((optimize("O0")))
int warm_up(int ms) {
    struct timespec timeStart, timeEnd;
    clock_gettime(CLOCK, &timeStart);

    int ret = 1;
    while(1) {
        for(int i = 0; i < 10000000; ++i) {
            ret = ret * (ret % 1000000007) + 1;
        }
        clock_gettime(CLOCK, &timeEnd);

        int64_t duration = (timeEnd.tv_sec - timeStart.tv_sec) * 1000000 + (timeEnd.tv_nsec - timeStart.tv_nsec) / 1000;
        int64_t duration_ms = duration / 1000;
        if(duration_ms >= ms) {
            break;
        }
    }
    clock_gettime(CLOCK, &timeEnd);
    int64_t duration = (timeEnd.tv_sec - timeStart.tv_sec) * 1000000 + (timeEnd.tv_nsec - timeStart.tv_nsec) / 1000;
    fprintf(stderr, "Warm-up time: %ld ms\n", duration/1000);
    return ret;
}