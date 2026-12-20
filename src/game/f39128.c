/* FUNC 0x39128 0xEC */
typedef struct Task {
    unsigned int flags;            /* 0x0 */
    void (*fn)(void);              /* 0x4 */
    char pad8[0x28 - 0x8];
    int sp;                        /* 0x28 */
    int w2C;                       /* 0x2C */
    char buf[4];                   /* 0x30 */
} Task;

register Task *cur asm("r12");
register char *sp asm("r1");
extern int D_75164;
extern Task *D_75108[];
extern int D_58FDBC;
extern Task *D_58FDC0;
extern int D_58FDC4;
extern unsigned int D_5813F0;
extern unsigned int D_580E28;

extern void stopwatch3_start(void);
extern void stopwatch3_read(void *);
extern void mtx_push(void);
extern void F_5051C(void);

void F_39128(void)
{
    int i, n;
    Task **pp;
    int s;

    n = D_75164;
    pp = D_75108;
    for (i = 0; i < n; i++, pp++) {
        stopwatch3_start();
        cur = *pp;
        asm ("mr %0,1" : "=r" (s));    /* the stack pointer, kept by the task */
        cur->sp = s;
        D_58FDC0 = cur;
        D_58FDBC = i;
        cur->w2C = D_58FDC4;
        if (cur->flags & 1)
            cur->fn();
        stopwatch3_read(cur->buf);
    }
    if ((D_5813F0 & 1) && (D_580E28 & 0x800))
        mtx_push();
    F_5051C();
}
