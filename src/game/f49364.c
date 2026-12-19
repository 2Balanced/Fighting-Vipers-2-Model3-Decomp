/* FUNC 0x49364 0xC4 */
typedef struct {
    char pad0[0x2];
    unsigned short f2;             /* 0x2 */
    char pad4[0xA - 0x4];
    unsigned short fA;             /* 0xA */
    char padC[0x20 - 0xC];
    unsigned short f20;            /* 0x20 */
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
    char pad19E4[0x1A38 - 0x19E4];
    unsigned short h1A38;          /* 0x1A38 */
} Globals;

register Globals *g asm("r14");

extern void F_4913C(unsigned short n);
extern void F_49098(unsigned short n);
extern int F_42E38(unsigned short x);
extern void F_492DC(void);

void F_49364(void)
{
    int a = g->w6C;
    int b = g->w19E0;
    Obj *s = g->p8C;
    unsigned short v;

    if (a & 0x10000000) {
        if (a & 0x400000)
            return;
        if (g->a0 & 0x2000) {
            F_42E38(s->f2);
            return;
        }
        v = s->fA;
        if (v != g->h5C) {
            if (!(g->h1A38 & 0x80)) {
                if (b & 0x800000)
                    v = s->f2;
                F_49098(v);
            } else if (b & 0x40000) {
                v = s->f20;
                if (a & 0x40000000)
                    F_4913C(v);
                else
                    F_42E38(v);
                return;
            } else {
                if (!(a & 0x20000000))
                    F_42E38(s->f2);
                return;
            }
        }
    } else {
        v = s->fA;
        if (g->h1A38 & 0x80)
            F_4913C(v);
        else
            F_42E38(v);
    }
    F_492DC();
}
