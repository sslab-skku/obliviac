typedef int i32;
typedef unsigned int u32;
typedef unsigned char u8;

// A simple manual string comparison function
int my_strcmp(const char *s1, const char *s2) {
    while (*s1 && *s2) {
        if (*s1 != *s2)
            return *s1 - *s2;
        s1++;
        s2++;
    }
    return *s1 - *s2;
}

int test1() {
    return my_strcmp("hello", "hello");
}

int test2() {
    return my_strcmp("hello", "world");
}

int test3() {
    return my_strcmp("hello", "HELLO");
}

int test4() {
    return my_strcmp("hello", "hello!");
}

int test5() {
    return my_strcmp("hello!", "hello");
}
