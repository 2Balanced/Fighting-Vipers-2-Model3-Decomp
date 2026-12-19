/* FUNC 0x49050 0x48 */
typedef struct {
    char pad0[0x4C];
    union {
        int w;                      /* 0x4C */
        unsigned short h[2];        /* 0x4C, 0x4E */
    } t;
    char pad1[0x5C - 0x50];
    unsigned short c;               /* 0x5C */
    char pad2[0xBA - 0x5E];
    unsigned char d;                /* 0xBA */
} G;

register G *g asm("r14");
extern void F_42E38(unsigned short);

void F_49050(void)
{
    unsigned short v;

    if (!g->d) {
        F_42E38(g->t.h[1]);
        v = g->c;
        g->d = 1;
        if (v)
            g->t.w = v;
    }
}
