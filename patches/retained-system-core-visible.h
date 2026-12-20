#pragma once
#include <unistd.h>
#include <sys/syscall.h>
// Paired diagnostic kernel accepts these tags only from PID1; getpid ABI stays intact.
static inline void TB328FUStage(unsigned stage) {
#if defined(__aarch64__) && defined(__ANDROID__)
    (void)syscall(__NR_getpid,0x54423328UL,(unsigned long)stage,0x55434e54UL);
#else
    (void)stage;
#endif
}
