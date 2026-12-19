/* FUNC 0x4D860 0x98 */
typedef struct {
    char pad0[0x48];
    int w48;                    /* 0x48 */
    char pad1[0x6C - 0x4C];
    int w6C;                    /* 0x6C */
    char pad2[0x74 - 0x70];
    int w74;                    /* 0x74 */
    char pad3[0x7C - 0x78];
    int w7C;                    /* 0x7C */
    char pad4[0xE8 - 0x80];
    int wE8;                    /* 0xE8 */
    char pad5[0x1A75 - 0xEC];
    unsigned char b1A75;        /* 0x1A75 */
    char pad6[0x5DF4 - 0x1A76];
    int w5DF4;                  /* 0x5DF4 */
} Globals;

typedef struct {
    char pad[0x1AE8];
    int w1AE8;                  /* 0x1AE8 */
} Other;

register Globals *g asm("r14");
register Other *h asm("r15");

extern void F_4CE18(void);

void F_4D860(void)
{
    int mask;

    if (g->wE8 & 2) {
        mask = 0;
        switch (g->b1A75) {
        case 8:
            mask = 0x80000000;
            break;
        case 9:
            mask = 0x40000000;
            break;
        }
        if ((g->w7C & mask) && !(h->w1AE8 & 0x20000) &&
            !(g->w74 & 0x4000000) && (g->w6C & 0x40800000) == 0x800000)
            g->w48 = g->w5DF4;
        else
            F_4CE18();
    } else {
        F_4CE18();
    }
}
