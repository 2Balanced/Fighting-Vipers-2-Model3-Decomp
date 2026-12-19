/* FUNC 0x4967C 0xCC */
typedef struct {
    char pad0[0x2];
    unsigned short f2;             /* 0x2 */
    char pad4[0xA - 0x4];
    unsigned short fA;             /* 0xA */
    char padC[0xE - 0xC];
    unsigned short fE;             /* 0xE */
    char pad10[0x56 - 0x10];
    unsigned short f56;            /* 0x56 */
    unsigned short f58;            /* 0x58 */
} Obj;

typedef struct {
    int a0;                        /* 0x0 */
    char pad4[0x6C - 0x4];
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
extern int F_42E38(unsigned short n);
extern void F_49098(unsigned short n);
extern void F_492DC(void);

void F_4967C(void)
{
    int a = g->w6C;
    int b = g->w19E0;
    Obj *s = g->p8C;
    unsigned short v;

    if (!(a & 0x10000000)) {
        v = s->fE;
        if (g->h1A38 & 0x80)
            F_4913C(v);
        else
            F_42E38(v);
        F_492DC();
    } else {
        if ((a & 0x300000) != 0x300000) {
            v = s->f56;
            if (g->a0 < 0 || (g->h1A38 & 0x80))
                F_42E38(v);
            else {
                v = s->fE;
                if (b & 0x800000)
                    F_42E38(v);
                else {
                    F_49098(v);
                    F_492DC();
                }
            }
        } else {
            if (g->a0 < 0) {
                if (a & 0x40000000)
                    F_42E38(s->f56);
                else
                    F_42E38(s->f58);
            } else {
                if (!(g->h1A38 & 0x80))
                    F_492DC();
            }
        }
    }
}
