/* FUNC 0x49428 0xC4 */
typedef struct {
    char pad0[0x6];
    unsigned short s6;            /* 0x6 */
    char pad8[0x4A - 0x8];
    unsigned short s4A;           /* 0x4A */
    unsigned short s4C;           /* 0x4C */
} Sub;

typedef struct {
    int w0;                       /* 0x0 */
    char pad4[0x4C - 0x4];
    int w4C;                      /* 0x4C */
    char pad50[0x6C - 0x50];
    int w6C;                      /* 0x6C */
    char pad70[0x8C - 0x70];
    Sub *w8C;                     /* 0x8C */
    char pad90[0x19E0 - 0x90];
    int w19E0;                    /* 0x19E0 */
    char pad19E4[0x1A38 - 0x19E4];
    unsigned short s1A38;         /* 0x1A38 */
} Globals;

register Globals *g asm("r14");

extern void F_4913C(unsigned short);
extern void F_49098(unsigned short);
extern void F_42E38(unsigned short);

void F_49428(void)
{
    int w6C = g->w6C;
    int w19E0 = g->w19E0;
    Sub *s = g->w8C;
    unsigned short v;

    if (w6C & 0x10000000) {
        v = s->s6;
        if (g->s1A38 & 0x80)
            F_42E38(v);
        else
            F_4913C(v);
    } else if ((w6C & 0x300000) != 0x200000) {
        if ((w19E0 & 0x800000) == 0 && (g->s1A38 & 0x80) != 0 && g->w0 >= 0)
            F_49098(s->s6);
        else
            F_42E38(s->s4A);
    } else {
        if (g->w0 < 0) {
            if (w6C & 0x40000000)
                F_42E38(s->s4C);
            else
                g->w4C = 0;
        }
    }
}
