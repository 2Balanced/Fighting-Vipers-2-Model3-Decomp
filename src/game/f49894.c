/* FUNC 0x49894 0xA0 */
typedef struct {
    char pad0[0x26];
    unsigned short f26;            /* 0x26 */
    char pad28[0x32 - 0x28];
    unsigned short f32;            /* 0x32 */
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

extern void F_4913C(unsigned short);
extern void F_49098(unsigned short);
extern void F_42E38(unsigned short);

void F_49894(void)
{
    int a = g->w6C;
    int b = g->w19E0;
    Obj *p = g->p8C;

    if (a & 0x10000000) {
        unsigned short v = p->f26;
        if (g->h1A38 & 0x80)
            F_42E38(v);
        else
            F_4913C(v);
    } else if ((a & 0x300000) == 0x300000) {
        if (g->a0 < 0)
            F_42E38(p->f32);
    } else if (b & 0x800000) {
        F_42E38(p->f32);
    } else if ((g->h1A38 & 0x80) && (g->a0 >= 0)) {
        F_49098(p->f26);
    } else {
        F_42E38(p->f32);
    }
}
