/* FUNC 0x62B40 0xE8 */
typedef struct {
    char pad0[0x54];
    int w54;                       /* 0x54 */
    char pad58[0x74 - 0x58];
    short h74;                     /* 0x74 */
    short h76;                     /* 0x76 */
    unsigned short h78;            /* 0x78 */
    short h7A;                     /* 0x7A */
    short h7C;                     /* 0x7C */
    char pad7E[0x82 - 0x7E];
    short h82;                     /* 0x82 */
} Obj;

typedef struct {
    char pad0[0x5E];
    unsigned short h5E;            /* 0x5E */
    char pad60[0xAC - 0x60];
    unsigned short hAC;            /* 0xAC */
    short hAE;                     /* 0xAE */
    char padB0[0x1A30 - 0xB0];
    unsigned short h1A30;          /* 0x1A30 */
} Global;

register Obj *cur asm("r12");
register Global *g asm("r14");

extern void F_62FB8(void);

void F_62B40(void)
{
    int f;
    short v;

    f = cur->w54;
    v = 0;
    if (f & 1) {
        if (g->hAE != 0)
            v = g->hAE;
        else
            v = g->h1A30 - g->h5E;
    }
    cur->h76 = v;
    cur->h78 = (f < 0) ? g->hAC : 0;
    v = cur->h7A;
    if (v != 0) {
        cur->h7A = --v;
        if (v == 0)
            F_62FB8();
        else
            f &= ~6;
    }
    v = cur->h7C;
    if (v != 0)
        cur->h7C = v - 1;
    v = cur->h82;
    if (v != 0)
        cur->h82 = v - 1;
    else
        f |= 0x8000;
    v = cur->h74;
    if (v != 0)
        cur->h74 = v - 1;
    cur->w54 = f;
}
