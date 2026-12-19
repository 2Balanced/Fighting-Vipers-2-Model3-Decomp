/* FUNC 0x491F0 0xEC */
typedef struct {
    unsigned short f0;             /* 0x0 */
    unsigned short f2;             /* 0x2 */
    unsigned short f4;             /* 0x4 */
    char pad6[0x1A];
    unsigned short f20;            /* 0x20 */
    char pad22[0x12];
    unsigned short f34;            /* 0x34 */
    char pad36[0xAA];
    unsigned short fE0;            /* 0xE0 */
} Obj;

typedef struct {
    int a0;                        /* 0x0 */
    char pad4[0x5C - 0x4];
    unsigned short h5C;            /* 0x5C */
    char pad5E[0x6C - 0x5E];
    int w6C;                       /* 0x6C */
    char pad70[0x8C - 0x70];
    Obj *p8C;                      /* 0x8C */
    char pad90[0x19E0 - 0x90];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A2A - 0x19E4];
    short s1A2A;                   /* 0x1A2A */
    char pad1A2C[0x1A38 - 0x1A2C];
    unsigned short h1A38;          /* 0x1A38 */
} Globals;

register Globals *g asm("r14");

extern void F_4913C(unsigned short n);
extern void F_49098(unsigned short n);
extern int F_42E38(unsigned short x);

void F_491F0(void)
{
    int a = g->w6C;
    int b = g->w19E0;
    Obj *s = g->p8C;
    unsigned short v;

    if (a & 4) {
        if (g->a0 >= 0)
            return;
        F_42E38(s->fE0);
        return;
    }
    if (a & 0x10000000) {
        v = s->f4;
        if (g->h1A38 & 0x80)
            F_42E38(v);
        else
            F_4913C(v);
        return;
    }
    if (a & 0x400000)
        return;
    if (g->a0 & 0x2000) {
        F_42E38(s->f0);
        return;
    }
    v = s->f4;
    if (g->h5C == v)
        return;
    if (g->h1A38 & 0x80) {
        if (b & 0x800000)
            v = s->f0;
        F_49098(v);
        return;
    }
    if ((b & 0x840000) == 0x40000) {
        v = s->f34;
        if (a & 0x40000000)
            F_4913C(v);
        else
            F_42E38(v);
        return;
    }
    if (a & 0x20000000) {
        if (!(a & 8))
            return;
        if (g->s1A2A != 0)
            return;
    }
    F_42E38(s->f0);
}
