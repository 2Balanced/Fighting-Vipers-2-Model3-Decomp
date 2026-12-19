/* FUNC 0x4D054 0xEC */
/* RODATA 0xA1D38 */
/* The flag compare needs the limit in a local: a literal `>= 11` compiles to
   `cmpwi 10`. */
typedef struct {
    char pad0[0x1C];
    float f1C;          /* 0x1C */
    char pad1[0x4];
    float f24;          /* 0x24 */
    char pad2[0x36];
    short s5E;          /* 0x5E */
    char pad3[0xC];
    int u6C;            /* 0x6C */
    char pad4[0x24];
    float f94;          /* 0x94 */
    char pad5[0x4];
    float f9C;          /* 0x9C */
    char pad6[0x1A];
    unsigned char bBA;  /* 0xBA */
    char pad7[0x75];
    float f130;         /* 0x130 */
    char pad8[0x4];
    float f138;         /* 0x138 */
    char pad9[0x18F2];
    short s1A2E;        /* 0x1A2E */
    short s1A30;        /* 0x1A30 */
} Globals;

register Globals *g asm("r14");

void F_4D054(void)
{
    float dx, dz, d2, s, n;
    int lim;

    switch (g->bBA) {
    case 0:
        dz = g->f138 - g->f9C;
        dx = g->f130 - g->f94;
        d2 = dx * dx + dz * dz;
        if (d2 < 4.0) {
            s = d2 / 2.5;
            dx *= s;
            dz *= s;
        }
        n = g->s1A2E;
        dx /= n;
        dz /= n;
        lim = 11;
        g->bBA = g->s5E >= lim;
        g->f1C = dx;
        g->f24 = dz;
        break;
    case 1:
        if (g->s5E <= g->s1A30)
            g->u6C |= 0x80000000;
        break;
    }
}
