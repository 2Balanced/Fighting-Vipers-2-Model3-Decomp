/* FUNC 0x495B0 0xCC */
typedef struct {
    char pad0[0x2];
    unsigned short f2;             /* 0x2 */
    char pad4[0xA - 0x4];
    unsigned short fA;             /* 0xA */
    char padC[0xC - 0xC];
    unsigned short fC;             /* 0xC */
    char padE[0x52 - 0xE];
    unsigned short f52;            /* 0x52 */
    unsigned short f54;            /* 0x54 */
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

void F_495B0(void)
{
    int a = g->w6C;
    int b = g->w19E0;
    Obj *s = g->p8C;
    unsigned short v;

    if (!(a & 0x10000000)) {
        v = s->fC;
        if (g->h1A38 & 0x80)
            F_4913C(v);
        else
            F_42E38(v);
        F_492DC();
    } else {
        if ((a & 0x300000) != 0x200000) {
            v = s->f52;
            if (g->a0 < 0 || (g->h1A38 & 0x80))
                F_42E38(v);
            else {
                v = s->fC;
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
                    F_42E38(s->f52);
                else
                    F_42E38(s->f54);
            } else {
                if (!(g->h1A38 & 0x80))
                    F_492DC();
            }
        }
    }
}
