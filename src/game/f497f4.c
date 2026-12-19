/* FUNC 0x497F4 0xA0 */
typedef struct {
    char pad[0x26];
    unsigned short s26;   /* 0x26 */
    char pad2[0x30 - 0x28];
    unsigned short s30;   /* 0x30 */
} Sub;

typedef struct {
    int w0;               /* 0x0 */
    char pad1[0x6C - 0x4];
    int w6C;              /* 0x6C */
    char pad2[0x8C - 0x70];
    Sub *w8C;             /* 0x8C */
    char pad3[0x19E0 - 0x90];
    int w19E0;            /* 0x19E0 */
    char pad4[0x1A38 - 0x19E4];
    unsigned short s1A38; /* 0x1A38 */
} G;

register G *g asm("r14");

extern void F_4913C(unsigned short);
extern void F_49098(unsigned short);
extern void F_42E38(unsigned short);

void F_497F4(void)
{
    int a = g->w6C;
    int b = g->w19E0;
    Sub *s = g->w8C;
    unsigned short v;

    if (a & 0x10000000) {
        v = s->s26;
        if (g->s1A38 & 0x80)
            F_42E38(v);
        else
            F_4913C(v);
    } else if ((a & 0x300000) == 0x200000) {
        if (g->w0 >= 0)
            return;
        F_42E38(s->s30);
    } else {
        if ((b & 0x800000) == 0 && (g->s1A38 & 0x80) != 0 && g->w0 >= 0)
            F_49098(s->s26);
        else
            F_42E38(s->s30);
    }
}
