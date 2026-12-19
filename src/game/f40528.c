/* FUNC 0x40528 0x154 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 0x4];
    short sC;                      /* 0xC */
    char padE[0x10 - 0xE];
    float f10;                     /* 0x10 */
    float f14;                     /* 0x14 */
    float f18;                     /* 0x18 */
    float f1C;                     /* 0x1C */
    float f20;                     /* 0x20 */
    float f24;                     /* 0x24 */
    char pad28[0x4C - 0x28];
    int w4C;                       /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    short s5C;                     /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    int w74;                       /* 0x74 */
    char pad78[0x94 - 0x78];
    float f94;                     /* 0x94 */
    float f98;                     /* 0x98 */
    float f9C;                     /* 0x9C */
    char padA0[0xAE - 0xA0];
    short sAE;                     /* 0xAE */
    char padB0[0xB2 - 0xB0];
    short sB2;                     /* 0xB2 */
    char padB4[0xEC - 0xB4];
    int wEC;                       /* 0xEC */
    char padF0[0x1A6 - 0xF0];
    short s1A6;                    /* 0x1A6 */
    char pad1A8[0x1AE - 0x1A8];
    short s1AE;                    /* 0x1AE */
    char pad1B0[0x19E0 - 0x1B0];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A2C - 0x19E4];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1A76 - 0x1A2E];
    unsigned char b1A76;           /* 0x1A76 */
    char pad1A77[0x1A8C - 0x1A77];
    float f1A8C;                   /* 0x1A8C */
    int w1A90;                     /* 0x1A90 */
    char pad1A94[0x1A98 - 0x1A94];
    int w1A98;                     /* 0x1A98 */
    char pad1A9C[0x1AA0 - 0x1A9C];
    int w1AA0;                     /* 0x1AA0 */
    int w1AA4;                     /* 0x1AA4 */
    short s1AA8;                   /* 0x1AA8 */
    char pad1AAA[0x1AAE - 0x1AAA];
    short s1AAE;                   /* 0x1AAE */
    short s1AB0;                   /* 0x1AB0 */
    char pad1AB2[0x1AB4 - 0x1AB2];
    float f1AB4;                   /* 0x1AB4 */
    float f1AB8;                   /* 0x1AB8 */
    float f1ABC;                   /* 0x1ABC */
    float f1AC0;                   /* 0x1AC0 */
    float f1AC4;                   /* 0x1AC4 */
    float f1AC8;                   /* 0x1AC8 */
    float f1ACC;                   /* 0x1ACC */
    float f1AD0;                   /* 0x1AD0 */
    float f1AD4;                   /* 0x1AD4 */
    float f1AD8;                   /* 0x1AD8 */
    float f1ADC;                   /* 0x1ADC */
    float f1AE0;                   /* 0x1AE0 */
    float f1AE4;                   /* 0x1AE4 */
    int w1AE8;                     /* 0x1AE8 */
    int w1AEC;                     /* 0x1AEC */
    int w1AF0;                     /* 0x1AF0 */
    int w1AF4;                     /* 0x1AF4 */
    int w1AF8;                     /* 0x1AF8 */
    char pad1AFC[0x1B00 - 0x1AFC];
    int w1B00;                     /* 0x1B00 */
    int w1B04;                     /* 0x1B04 */
    short s1B08;                   /* 0x1B08 */
    short s1B0A;                   /* 0x1B0A */
    short s1B0C;                   /* 0x1B0C */
    short s1B0E;                   /* 0x1B0E */
    short s1B10;                   /* 0x1B10 */
    short s1B12;                   /* 0x1B12 */
    char pad1B14[0x1B16 - 0x1B14];
    unsigned char b1B16;           /* 0x1B16 */
    char pad1B17[0x2318 - 0x1B17];
    unsigned char b2318;           /* 0x2318 */
    unsigned char b2319;           /* 0x2319 */
    char pad231A[0x61E8 - 0x231A];
    float f61E8;                   /* 0x61E8 */
    float f61EC;                   /* 0x61EC */
    float f61F0;                   /* 0x61F0 */
} G;

register G *g asm("r14");

void F_40528(void)
{
    g->w1A90 = g->w0;
    g->w1AA0 = g->w1AE8;
    g->w1AA4 = g->w1A98;
    g->w1A98 = g->w70;
    g->s1AAE = g->sAE;
    g->s1AB0 = g->s5C;
    g->s1AA8 = g->s5E;
    g->f1A8C = g->f58;
    g->f1AD8 = g->f1C;
    g->f1ADC = g->f20;
    g->f1AE0 = g->f24;
    g->f1AB4 = g->f10;
    g->f1AB8 = g->f14;
    g->f1ABC = g->f18;
    g->f1AC0 = g->f94;
    g->f1AC4 = g->f98;
    g->f1AC8 = g->f9C;
    g->f1ACC = g->f61E8;
    g->f1AD0 = g->f61EC;
    g->f1AD4 = g->f61F0;
    g->w1AE8 = g->w6C;
    g->w1AEC = g->w70;
    g->w1AF0 = g->w19E0;
    g->w1AF4 = g->w0;
    g->w1B00 = g->w74;
    g->w1AF8 = g->wEC;
    g->s1B08 = g->s5E;
    g->f1AE4 = g->f58;
    g->s1B0A = g->s1A2C;
    g->s1B12 = g->s1A6;
    g->s1B0C = g->sC;
    g->s1B0E = g->s1AE;
    g->s1B10 = g->sB2;
    g->w1B04 = g->w4C;
    g->b1B16 = g->b1A76;
    g->b2319 = g->b2318;
}
