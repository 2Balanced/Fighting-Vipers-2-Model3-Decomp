/* FUNC 0x4E5F8 0xD0 */
/* RODATA 0xA1DF8 */
typedef struct {
    char pad0[0x5E];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0xAE - 0x70];
    unsigned short hAE;            /* 0xAE */
    char padB0[0x1A28 - 0xB0];
    short s1A28;                   /* 0x1A28 */
    char pad1A2A[0x1A30 - 0x1A2A];
    short s1A30;                   /* 0x1A30 */
    char pad1A32[0x1A70 - 0x1A32];
    signed char b1A70;             /* 0x1A70 */
    char pad1A71[0x604A - 0x1A71];
    unsigned short h604A;          /* 0x604A */
    char pad604C[0x6051 - 0x604C];
    signed char b6051;             /* 0x6051 */
} G;

register G *g asm("r14");

const signed char D_A1DF8[][3] = {
    {4, 12, 5},
    {8, 8, 9},
};

short F_4E5F8(signed char idx)
{
    int a, b;
    short r, t;
    signed char v;

    a = g->s1A30;
    b = g->s1A28;
    r = 0;
    if (a <= 0)
        a = b;
    else if (a > b)
        a = b;
    b = g->s5E;
    v = D_A1DF8[idx][0];
    if (b <= a) {
        r = a - b;
        if (g->w6C & 0x20000) {
            v = D_A1DF8[idx][2];
            if (idx != 0)
                t = g->h604A + g->hAE;
            else
                t = g->h604A + g->b1A70;
            r += t;
        } else
            v = D_A1DF8[idx][1];
    }
    g->b6051 = v;
    return r;
}
