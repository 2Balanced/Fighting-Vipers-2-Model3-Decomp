/* FUNC 0x48DE4 0x34 */
typedef struct {
    char pad0[0x48];
    union {
        int w;
        struct { unsigned short hi, lo; } h;
    } t;                    /* 0x48 (F_48604 reads its first byte) */
    int f4c;                /* 0x4C */
} Globals;

register Globals *g asm("r14");

extern void F_42E38(int);

void F_48DE4(void)
{
    unsigned short n = g->t.h.lo;

    g->f4c = g->t.w;
    if (n)
        F_42E38(n);
}
