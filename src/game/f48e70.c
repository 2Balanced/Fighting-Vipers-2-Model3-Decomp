/* FUNC 0x48E70 0x44 */
typedef struct {
    char pad0[0x48];
    int a;           /* 0x48 */
    union {
        int w;       /* 0x4C */
        struct {
            short lo;  /* 0x4C */
            short hi;  /* 0x4E */
        } h;
    } t;
    char pad50[0x14];
    short d;         /* 0x64 */
    char pad66[0x54];
    char e;          /* 0xBA */
    char padBB[0x5D39];
    int f;           /* 0x5DF4 */
} Globals;

register Globals *g asm("r14");
extern void F_42E38(short);

void F_48E70(void)
{
    int tmp = g->a;
    g->e = 0;
    g->d = 0;
    g->t.w = tmp;
    g->f = 0;
    F_42E38(g->t.h.hi);
}
