/* FUNC 0x49748 0xAC */
typedef struct {
    char pad0[0x26];
    unsigned short s26;            /* 0x26 */
    char pad28[0x2E - 0x28];
    unsigned short s2E;            /* 0x2E */
} Sub;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x5C - 0x4];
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

void F_49748(void)
{
    Sub *s;
    unsigned short v;

    s = g->w8C;
    if (g->w6C & 0x10000000) {
        v = s->s26;
        if (g->w0 < 0 || (g->s1A38 & 0x80))
            F_42E38(v);
        else
            F_4913C(v);
    } else if (g->w0 & 0x2000) {
        F_42E38(s->s2E);
    } else {
        v = s->s26;
        if (v != g->s5C) {
            if (!(g->w19E0 & 0x40000))
                F_42E38(s->s2E);
            else if (g->s1A38 & 0x80)
                F_49098(v);
            else if ((g->w19E0 & 0x200000) || g->w0 < 0)
                F_42E38(s->s2E);
        }
    }
}
