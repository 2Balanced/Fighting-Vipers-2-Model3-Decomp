/* FUNC 0x49934 0xB4 */
typedef struct {
    char pad0[0x1C];
    unsigned short f1C;            /* 0x1C */
    unsigned short f1E;            /* 0x1E */
    char pad20[0x28 - 0x20];
    unsigned short f28;            /* 0x28 */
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

extern void F_4913C(unsigned short);
extern void F_49098(unsigned short);
extern void F_42E38(unsigned short);
extern void F_492DC(void);

void F_49934(void)
{
    Obj *p = g->p8C;
    unsigned short v;

    if (!(g->w6C & 0x10000000)) {
        v = p->f28;
        if (g->a0 < 0) {
            F_42E38(v);
            return;
        }
        if (g->h1A38 & 0x80)
            F_4913C(v);
        else
            F_42E38(v);
    } else {
        if (g->a0 & 0x2000) {
            F_42E38(p->f1E);
            return;
        }
        v = p->f28;
        if (v != g->h5C) {
            if (g->h1A38 & 0x80) {
                if (!(g->w19E0 & 0x40000))
                    F_42E38(p->f1C);
                return;
            }
            F_49098(v);
        }
    }
    F_492DC();
}
