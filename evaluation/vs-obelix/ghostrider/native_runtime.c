#if !defined(__x86_64__)
#error "native baseline timing currently uses Linux x86-64 syscalls"
#endif

typedef __INT64_TYPE__ int64_t;
typedef __SIZE_TYPE__ size_t;

#if defined(__clang__)
#define GHOSTRIDER_NATIVE_ENTRY_ATTR __attribute__((noinline, optnone))
#else
#define GHOSTRIDER_NATIVE_ENTRY_ATTR __attribute__((noinline, optimize("O0")))
#endif

struct timespec {
    long tv_sec;
    long tv_nsec;
};

enum {
    CLOCK_MONOTONIC = 1,
    SYS_write = 1,
    SYS_exit = 60,
    SYS_clock_gettime = 228,
};

static long native_syscall1(long nr, long a1)
{
    long ret;
    __asm__ volatile("syscall"
                     : "=a"(ret)
                     : "a"(nr), "D"(a1)
                     : "rcx", "r11", "memory");
    return ret;
}

static long native_syscall2(long nr, long a1, long a2)
{
    long ret;
    __asm__ volatile("syscall"
                     : "=a"(ret)
                     : "a"(nr), "D"(a1), "S"(a2)
                     : "rcx", "r11", "memory");
    return ret;
}

static long native_syscall3(long nr, long a1, long a2, long a3)
{
    long ret;
    __asm__ volatile("syscall"
                     : "=a"(ret)
                     : "a"(nr), "D"(a1), "S"(a2), "d"(a3)
                     : "rcx", "r11", "memory");
    return ret;
}

static void native_write_all(const char *buf, unsigned long len)
{
    while (len > 0) {
        long written = native_syscall3(SYS_write, 1, (long)buf, (long)len);
        if (written <= 0) return;
        buf += written;
        len -= (unsigned long)written;
    }
}

static void native_print_i64(int64_t value)
{
    char buf[32];
    int pos = 31;
    buf[pos--] = '\n';
    if (value == 0) {
        buf[pos--] = '0';
    } else {
        int negative = value < 0;
        unsigned long long x = negative ? (unsigned long long)(-value)
                                        : (unsigned long long)value;
        while (x > 0) {
            buf[pos--] = (char)('0' + (x % 10));
            x /= 10;
        }
        if (negative) buf[pos--] = '-';
    }
    native_write_all(&buf[pos + 1], (unsigned long)(31 - pos));
}

static int native_atoi(const char *s)
{
    int value = 0;
    while (*s >= '0' && *s <= '9') {
        value = value * 10 + (*s - '0');
        s++;
    }
    return value;
}

void *memset(void *s, int c, size_t n)
{
    unsigned char *p = (unsigned char *)s;
    for (size_t i = 0; i < n; i++) p[i] = (unsigned char)c;
    return s;
}

void *memcpy(void *dest, const void *src, size_t n)
{
    unsigned char *d = (unsigned char *)dest;
    const unsigned char *s = (const unsigned char *)src;
    for (size_t i = 0; i < n; i++) d[i] = s[i];
    return dest;
}

static int64_t native_now_ns(void)
{
    struct timespec ts;
    native_syscall2(SYS_clock_gettime, CLOCK_MONOTONIC, (long)&ts);
    return (int64_t)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

volatile int native_sink = 0;

#define GHOSTRIDER_NATIVE_DEFINE_MAIN()                                      \
    __attribute__((used)) int native_main(int argc, char **argv)             \
    {                                                                        \
        int repeat = 1;                                                       \
        if (argc > 1) repeat = native_atoi(argv[1]);                          \
        if (repeat < 1) return 2;                                             \
        volatile int warmup = entry(1);                                       \
        int64_t start = native_now_ns();                                      \
        volatile int result = entry(repeat);                                  \
        int64_t end = native_now_ns();                                        \
        native_sink = warmup ^ result;                                        \
        native_print_i64(end - start);                                        \
        return 0;                                                            \
    }                                                                        \
    __attribute__((naked, noreturn)) void _start(void)                       \
    {                                                                        \
        __asm__ volatile(                                                     \
            "movq (%%rsp), %%rdi\n"                                           \
            "leaq 8(%%rsp), %%rsi\n"                                         \
            "call native_main\n"                                             \
            "movq %%rax, %%rdi\n"                                            \
            "movq $60, %%rax\n"                                              \
            "syscall\n"                                                      \
            :                                                                \
            :                                                                \
            : "rax", "rdi", "rsi", "rcx", "r11", "memory");               \
    }
