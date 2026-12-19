/* FUNC 0x494EC 0xC4 */
typedef struct {
    char pad0[0x8];
    unsigned short s8;             /* 0x8 */
    char padA[0x4E - 0xA];
    unsigned short s4E;            /* 0x4E */
    unsigned short s50;            /* 0x50 */
} Sub;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x4C - 0x4];
    int w4C;                       /* 0x4C */
    char pad50[0x5C - 0x50];
    unsigned short s5C;            /* 0x5C */
    char pad5E[0x6C - 0x5E];
    int w6C;                       /* 0x6C */
    char pad70[0x8C - 0x70];
    Sub *w8C;                      /* 0x8C */
    char pad90[0x19E0 - 0x90];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A38 - 0x19E4];
    unsigned short s1A38;          /* 0x1A38 */
} Globals;

register Globals *g asm("r14");

extern void F_4913C(unsigned short);
extern void F_49098(unsigned short);
extern void F_42E38(unsigned short);

void F_494EC(void)
{
    int a, b;
    Sub *s;

    a = g->w6C;
    b = g->w19E0;
    s = g->w8C;
    if (a & 0x10000000) {
        unsigned short v = s->s8;
        if (g->s1A38 & 0x80)
            F_42E38(v);
        else
            F_4913C(v);
    } else if ((a & 0x300000) != 0x300000) {
        if ((b & 0x800000) == 0 && (g->s1A38 & 0x80) != 0 && g->w0 >= 0)
            F_49098(s->s8);
        else
            F_42E38(s->s4E);
    } else {
        if (g->w0 < 0) {
            if (a & 0x40000000)
                F_42E38(s->s50);
            else
                g->w4C = 0;
        }
    }
}
