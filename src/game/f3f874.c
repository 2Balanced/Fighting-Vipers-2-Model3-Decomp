/* FUNC 0x3F874 0x624 */
/* RODATA 0xA14EC */
/* DATA 0x2748C0 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    int w0, w4, w8;                /* 0x0 */
    float fC;                      /* 0xC */
    int w10;                       /* 0x10 */
} Bone;

typedef struct Player {
    int w0;                        /* 0x0 */
    void (*p4)(void);              /* 0x4 */
    signed char b8;                /* 0x8 */
    char pad9[0xA - 0x9];
    short sA;                      /* 0xA */
    unsigned short hC;             /* 0xC */
    short sE;                      /* 0xE */
    float f10;                     /* 0x10 */
    float f14;                     /* 0x14 */
    float f18;                     /* 0x18 */
    float f1C;                     /* 0x1C */
    float f20;                     /* 0x20 */
    float f24;                     /* 0x24 */
    char pad28[0x44 - 0x28];
    struct Player *p44;            /* 0x44 */
    unsigned char b48;             /* 0x48 */
    unsigned char b49;             /* 0x49 */
    short s4A;                     /* 0x4A */
    unsigned char b4C;             /* 0x4C */
    unsigned char b4D;             /* 0x4D */
    short s4E;                     /* 0x4E */
    unsigned char b50;             /* 0x50 */
    unsigned char b51;             /* 0x51 */
    short s52;                     /* 0x52 */
    unsigned char b54;             /* 0x54 */
    unsigned char b55;             /* 0x55 */
    short s56;                     /* 0x56 */
    char pad58[0x5C - 0x58];
    short s5C;                     /* 0x5C */
    char pad5E[0x64 - 0x5E];
    short s64;                     /* 0x64 */
    unsigned short h66;            /* 0x66 */
    unsigned short h68;            /* 0x68 */
    unsigned short h6A;            /* 0x6A */
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    int w74;                       /* 0x74 */
    int w78;                       /* 0x78 */
    int w7C;                       /* 0x7C */
    char pad80[0x90 - 0x80];
    float f90;                     /* 0x90 */
    float f94;                     /* 0x94 */
    float f98;                     /* 0x98 */
    float f9C;                     /* 0x9C */
    char padA0[0xA8 - 0xA0];
    float fA8;                     /* 0xA8 */
    short sAC;                     /* 0xAC */
    short sAE;                     /* 0xAE */
    short sB0;                     /* 0xB0 */
    unsigned short hB2;            /* 0xB2 */
    unsigned short hB4;            /* 0xB4 */
    unsigned short hB6;            /* 0xB6 */
    char padB8[0xBA - 0xB8];
    unsigned char bBA;             /* 0xBA */
    unsigned char bBB;             /* 0xBB */
    int wBC;                       /* 0xBC */
    int wC0;                       /* 0xC0 */
    int wC4;                       /* 0xC4 */
    int wC8;                       /* 0xC8 */
    int wCC;                       /* 0xCC */
    int wD0;                       /* 0xD0 */
    int wD4;                       /* 0xD4 */
    int wD8;                       /* 0xD8 */
    int wDC;                       /* 0xDC */
    int wE0;                       /* 0xE0 */
    char padE4[0xE8 - 0xE4];
    int wE8;                       /* 0xE8 */
    int wEC;                       /* 0xEC */
    char padF0[0xF8 - 0xF0];
    float fF8;                     /* 0xF8 */
    float fFC;                     /* 0xFC */
    float f100;                    /* 0x100 */
    float f104;                    /* 0x104 */
    float f108;                    /* 0x108 */
    float f10C;                    /* 0x10C */
    float f110;                    /* 0x110 */
    char pad114[0x130 - 0x114];
    float f130;                    /* 0x130 */
    float f134;                    /* 0x134 */
    float f138;                    /* 0x138 */
    char pad13C[0x170 - 0x13C];
    float f170;                    /* 0x170 */
    float f174;                    /* 0x174 */
    float f178;                    /* 0x178 */
    float f17C;                    /* 0x17C */
    float f180;                    /* 0x180 */
    float f184;                    /* 0x184 */
    char pad188[0x19C - 0x188];
    short s19C;                    /* 0x19C */
    short s19E;                    /* 0x19E */
    short s1A0;                    /* 0x1A0 */
    short s1A2;                    /* 0x1A2 */
    short s1A4;                    /* 0x1A4 */
    short s1A6;                    /* 0x1A6 */
    short s1A8;                    /* 0x1A8 */
    short s1AA;                    /* 0x1AA */
    char pad1AC[0x1AE - 0x1AC];
    unsigned short h1AE;           /* 0x1AE */
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0x1B9 - 0x1B4];
    unsigned char b1B9;            /* 0x1B9 */
    unsigned char b1BA;            /* 0x1BA */
    unsigned char b1BB;            /* 0x1BB */
    Vec v1BC[32];                  /* 0x1BC */
    Vec v33C[32];                  /* 0x33C */
    Vec v4BC[32];                  /* 0x4BC */
    Vec v63C[32];                  /* 0x63C */
    Vec v7BC[32];                  /* 0x7BC */
    Vec v93C[32];                  /* 0x93C */
    float fABC[32];                /* 0xABC */
    float fB3C[32];                /* 0xB3C */
    float fBBC[32];                /* 0xBBC */
    char padC3C[0xDBC - 0xC3C];
    Vec *pDBC;                     /* 0xDBC */
    Vec *pDC0;                     /* 0xDC0 */
    Vec *pDC4;                     /* 0xDC4 */
    Vec *pDC8;                     /* 0xDC8 */
    Vec *pDCC;                     /* 0xDCC */
    Vec *pDD0;                     /* 0xDD0 */
    Bone *pDD4;                    /* 0xDD4 */
    char padDD8[0xE88 - 0xDD8];
    int wE88;                      /* 0xE88 */
    char padE8C[0xEA0 - 0xE8C];
    unsigned int wEA0;             /* 0xEA0 */
    char padEA4[0xEC4 - 0xEA4];
    short sEC4;                    /* 0xEC4 */
    short sEC6;                    /* 0xEC6 */
    short sEC8[15];                /* 0xEC8 */
    char padEE6[0xEE8 - 0xEE6];
    short sEE8;                    /* 0xEE8 */
    short sEEA;                    /* 0xEEA */
    char padEEC[0xEFA - 0xEEC];
    unsigned char bEFA;            /* 0xEFA */
    char padEFB[0xEFC - 0xEFB];
    int wEFC;                      /* 0xEFC */
    float fF00;                    /* 0xF00 */
    float fF04;                    /* 0xF04 */
    float fF08;                    /* 0xF08 */
    float fF0C;                    /* 0xF0C */
    float fF10;                    /* 0xF10 */
    float fF14;                    /* 0xF14 */
    float fF18;                    /* 0xF18 */
    float fF1C;                    /* 0xF1C */
    float fF20;                    /* 0xF20 */
    float fF24;                    /* 0xF24 */
    short sF28;                    /* 0xF28 */
    unsigned char bF2A;            /* 0xF2A */
    char padF2B[0x19C8 - 0xF2B];
    unsigned char b19C8;           /* 0x19C8 */
    unsigned char b19C9;           /* 0x19C9 */
    unsigned char b19CA;           /* 0x19CA */
    char pad19CB[0x19CC - 0x19CB];
    float f19CC;                   /* 0x19CC */
    float f19D0;                   /* 0x19D0 */
    float f19D4;                   /* 0x19D4 */
    char pad19D8[0x1A18 - 0x19D8];
    float f1A18;                   /* 0x1A18 */
    float f1A1C;                   /* 0x1A1C */
    char pad1A20[0x1A62 - 0x1A20];
    short s1A62;                   /* 0x1A62 */
    short s1A64;                   /* 0x1A64 */
    short s1A66;                   /* 0x1A66 */
    short s1A68;                   /* 0x1A68 */
    char pad1A6A[0x1A84 - 0x1A6A];
    unsigned char b1A84;           /* 0x1A84 */
    unsigned char b1A85;           /* 0x1A85 */
    unsigned char b1A86;           /* 0x1A86 */
    unsigned char b1A87;           /* 0x1A87 */
    char pad1A88[0x1A8C - 0x1A88];
    float f1A8C;                   /* 0x1A8C */
    int w1A90;                     /* 0x1A90 */
    int w1A94;                     /* 0x1A94 */
    int w1A98;                     /* 0x1A98 */
    int w1A9C;                     /* 0x1A9C */
    int w1AA0;                     /* 0x1AA0 */
    int w1AA4;                     /* 0x1AA4 */
    short s1AA8;                   /* 0x1AA8 */
    char pad1AAA[0x1AAC - 0x1AAA];
    short s1AAC;                   /* 0x1AAC */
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
    char pad1AF4[0x1AF8 - 0x1AF4];
    int w1AF8;                     /* 0x1AF8 */
    int w1AFC;                     /* 0x1AFC */
    char pad1B00[0x1B08 - 0x1B00];
    short s1B08;                   /* 0x1B08 */
    short s1B0A;                   /* 0x1B0A */
    unsigned short h1B0C;          /* 0x1B0C */
    unsigned short h1B0E;          /* 0x1B0E */
    unsigned short h1B10;          /* 0x1B10 */
    short s1B12;                   /* 0x1B12 */
    short s1B14;                   /* 0x1B14 */
    unsigned char b1B16;           /* 0x1B16 */
    char pad1B17[0x2318 - 0x1B17];
    unsigned char b2318;           /* 0x2318 */
    char pad2319[0x2320 - 0x2319];
    int w2320;                     /* 0x2320 */
    int w2324;                     /* 0x2324 */
    int w2328;                     /* 0x2328 */
    int w232C;                     /* 0x232C */
    char pad2330[0x2350 - 0x2330];
    short s2350;                   /* 0x2350 */
    char pad2352[0x236C - 0x2352];
    unsigned char b236C;           /* 0x236C */
    char pad236D[0x5DD8 - 0x236D];
    int w5DD8;                     /* 0x5DD8 */
    char pad5DDC[0x5DF0 - 0x5DDC];
    int w5DF0;                     /* 0x5DF0 */
    int w5DF4;                     /* 0x5DF4 */
    int w5DF8;                     /* 0x5DF8 */
    char pad5DFC[0x5E00 - 0x5DFC];
    int w5E00;                     /* 0x5E00 */
    int w5E04;                     /* 0x5E04 */
    short s5E08;                   /* 0x5E08 */
    short s5E0A;                   /* 0x5E0A */
    float f5E0C;                   /* 0x5E0C */
    float f5E10;                   /* 0x5E10 */
    char pad5E14[0x5E34 - 0x5E14];
    unsigned char b5E34;           /* 0x5E34 */
    unsigned char b5E35;           /* 0x5E35 */
    unsigned char b5E36;           /* 0x5E36 */
    unsigned char b5E37;           /* 0x5E37 */
    unsigned char b5E38;           /* 0x5E38 */
    char pad5E39[0x5E3C - 0x5E39];
    int w5E3C;                     /* 0x5E3C */
    short s5E40;                   /* 0x5E40 */
    char pad5E42[0x5FA8 - 0x5E42];
    int w5FA8;                     /* 0x5FA8 */
    char pad5FAC[0x5FBA - 0x5FAC];
    short s5FBA;                   /* 0x5FBA */
    char pad5FBC[0x5FD8 - 0x5FBC];
    float f5FD8;                   /* 0x5FD8 */
    float f5FDC;                   /* 0x5FDC */
    float f5FE0;                   /* 0x5FE0 */
    float f5FE4;                   /* 0x5FE4 */
    float f5FE8;                   /* 0x5FE8 */
    char pad5FEC[0x6038 - 0x5FEC];
    short s6038;                   /* 0x6038 */
    short s603A;                   /* 0x603A */
    short s603C;                   /* 0x603C */
    short s603E;                   /* 0x603E */
    short s6040;                   /* 0x6040 */
    short s6042;                   /* 0x6042 */
    short s6044;                   /* 0x6044 */
    short s6046;                   /* 0x6046 */
    short s6048;                   /* 0x6048 */
    short s604A;                   /* 0x604A */
    short s604C;                   /* 0x604C */
    unsigned char b604E;           /* 0x604E */
    char pad604F[0x6051 - 0x604F];
    unsigned char b6051;           /* 0x6051 */
    unsigned char b6052;           /* 0x6052 */
    unsigned char b6053;           /* 0x6053 */
    unsigned char b6054;           /* 0x6054 */
    unsigned char b6055;           /* 0x6055 */
    unsigned char b6056;           /* 0x6056 */
    unsigned char b6057;           /* 0x6057 */
    unsigned char b6058;           /* 0x6058 */
    unsigned char b6059;           /* 0x6059 */
    unsigned char b605A;           /* 0x605A */
    char pad605B[0x605C - 0x605B];
    int w605C;                     /* 0x605C */
    int w6060;                     /* 0x6060 */
    char pad6064[0x6074 - 0x6064];
    short s6074;                   /* 0x6074 */
    unsigned char b6076;           /* 0x6076 */
    unsigned char b6077;           /* 0x6077 */
    unsigned char b6078;           /* 0x6078 */
    signed char b6079;           /* 0x6079 */
    signed char b607A;           /* 0x607A */
    signed char b607B;           /* 0x607B */
    char pad607C[0x60A4 - 0x607C];
    int w60A4;                     /* 0x60A4 */
} Player;

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char D_581456, D_58145F;
extern signed char D_58145C;
extern float D_5817F4, D_5813E8;
extern int D_11F04C, D_5813F0;
extern char D_3E51A8[], D_3C43A8[], D_30E04C[];
extern int D_75140, D_75144;
extern void stopwatch1_start(void), F_556DC(void), F_3FE98(void), F_40134(void);
extern void joint_load(char *);
extern void F_67B80(), F_5756C(void), F_575A0(void);
extern int stopwatch1_read();

extern unsigned short D_120544[];
extern unsigned short D_120546[];

unsigned short *D_2748C0[] = {D_120544, D_120546};

void F_3F874(void)
{
    unsigned char bit;
    unsigned short n;
    int i;
    unsigned int j;
    float *a, *b, *c;
    Bone *p;

    stopwatch1_start();
    g = cur;
    g2 = g->p44;
    g->p4 = F_40134;
    bit = 1 << g->b8;
    if (D_581456 > 1 || (D_58145F == bit && D_58145C != 1))
        g->w0 &= 0x803;
    else
        g->w0 &= 1;
    g->b48 = 0;
    g->b49 = 0;
    g->s4A = 0;
    g->b4C = 0;
    g->b4D = 0;
    g->s4E = 0;
    g->b50 = 0;
    g->b51 = 0;
    g->s52 = 0;
    g->b54 = 0;
    g->b55 = 0;
    g->s56 = 0;
    g->w6C = 0;
    g->w70 = 0;
    g->sA = 0;
    g->sE = 0;
    g->sEE8 = 0;
    g->s2350 = 0;
    g->f98 = 1.0f;
    g->f90 = 2.0f;
    g->f1C = 0;
    g->f20 = 0;
    g->f24 = 0;
    g->fF8 = 0;
    g->fFC = 0;
    g->f100 = 0;
    g->f108 = 0;
    g->f10C = 0;
    g->f110 = 0;
    g->f130 = 0;
    g->f134 = 0;
    g->f138 = 0;
    g->f104 = 0;
    g->wE8 = 0;
    g->s1A6 = 0;
    g->s1A8 = 0;
    g->s1AA = 0;
    g->wEC = 0;
    g->b6053 = 0;
    g->b6054 = 0;
    g->b6055 = 0;
    g->b6056 = 0;
    g->w5DD8 = 0;
    g->sAE = 0;
    g->s604A = 0;
    g->s6048 = 0;
    g->s604C = 0;
    g->b2318 = 0;
    g->w5DF0 = 0;
    g->s603E = 0;
    g->s603A = 0;
    g->s6040 = 0;
    g->b1A86 = 0;
    g->b1A87 = 0;
    g->s1A62 = 0;
    g->s1A64 = 0;
    g->b1A84 = 0;
    g->s1A66 = 0;
    g->s1A68 = 0;
    g->b1A85 = 0;
    g->s1AAE = 0;
    g->s6038 = 0;
    g->f5FE4 = 0;
    g->f5FE8 = 0;
    g->b6057 = 0;
    g->b6058 = 0;
    g->s64 = 0;
    g->w74 = 0;
    g->w78 = 0;
    g->w7C = 0;
    g->sAC = 0;
    g->sB0 = 0;
    g->bBA = 0;
    g->bBB = 0;
    g->f170 = 0;
    g->f174 = 0;
    g->f178 = 0;
    g->f17C = 0;
    g->f180 = 0;
    g->f184 = 0;
    g->s19C = 0;
    g->s19E = 0;
    g->s1A0 = 0;
    g->s1A2 = 0;
    g->s1A4 = 0;
    g->b1B9 = 0;
    g->b1BA = 0;
    g->b1BB = 0;
    g->wE88 = 0;
    g->sEC6 = 0;
    g->sEEA = 0;
    g->bEFA = 0;
    g->s5C = 0;
    g->w1A90 = 0;
    g->s1AB0 = 0;
    g->s1AAC = 0;
    g->w1A94 = 0;
    g->w1A98 = 0;
    g->w1AA0 = 0;
    g->w1AA4 = 0;
    g->w1A9C = 0;
    g->s1AA8 = 0;
    g->f1A8C = 0;
    g->w1AE8 = 0;
    g->w1AEC = 0;
    g->w1AF0 = 0;
    g->w1AF8 = 0;
    g->w1AFC = 0;
    g->s1B08 = 0;
    g->f1AE4 = 0;
    g->s1B0A = 0;
    g->s1B12 = 0;
    g->s1B14 = 0;
    g->b1B16 = 0;
    g->wEFC = 0;
    g->fF00 = 0;
    g->fF04 = 0;
    g->fF08 = 0;
    g->fF0C = 0;
    g->fF10 = 0;
    g->fF14 = 0;
    g->fF18 = 0;
    g->fF1C = 0;
    g->fF20 = 0;
    g->fF24 = 0;
    g->sF28 = 0;
    g->bF2A = 0;
    g->w2320 = 0;
    g->w2324 = 0;
    g->w2328 = 0;
    g->b236C = 0;
    g->f5FD8 = 0;
    g->f5FDC = 0;
    g->f5FE0 = 0;
    g->s603C = 0;
    g->s6042 = 0;
    g->s6044 = 0;
    g->s6046 = 0;
    g->sEC4 = 0;
    g->b6051 = 0;
    g->b6052 = 0;
    g->w5DF4 = 0;
    g->f1A18 = 0;
    g->f1A1C = 0;
    g->w5FA8 = 0;
    g->s5FBA = 0;
    g->w5E3C = 0;
    g->s5E40 = 0;
    g->b19C8 = 0;
    g->b19CA = 0;
    g->b19C9 = 0;
    g->f19CC = 0;
    g->f19D0 = 0;
    g->f19D4 = 0;
    g->w232C = 0;
    g->w5E04 = 0;
    g->w5E00 = 0;
    g->s5E08 = 0;
    g->s5E0A = 0;
    g->f5E0C = 0;
    g->f5E10 = 0;
    g->w605C = 0;
    g->b6076 = 0;
    g->s6074 = 0;
    g->b6059 = 0;
    g->b605A = 0;
    g->fA8 = 0;
    g->w5DF8 = 0;
    g->w6060 = 0;
    g->b5E34 = 0;
    g->b5E35 = 0;
    g->b5E36 = 0;
    g->b5E37 = 0;
    g->b5E38 = 0;
    g->b604E = 0;
    g->b6078 = 0;
    g->b6077 = 0;
    D_5817F4 = 1.0f;
    g->f1AD8 = 0;
    g->f1ADC = 0;
    g->f1AE0 = 0;
    g->f1B0 = D_5813E8;
    g->w60A4 = 0;
    g->wBC = 0x4217;
    g->wC0 = 0;
    g->wC4 = 0x4217;
    g->wC8 = 0x4217;
    g->wCC = 0;
    g->wD0 = 0x1830;
    g->wD4 = 0;
    g->wD8 = 0x1830;
    g->wDC = 0x1830;
    g->wE0 = 0;
    g->b6079 = -1;
    g->b607A = -1;
    g->b607B = -1;
    F_556DC();
    for (i = 0; i < 15; i++)
        g->sEC8[i] = 0;
    if (D_11F04C & 0x100)
        n = g->h68 = *D_2748C0[g->b8];
    else
        n = g->h68;
    if (D_5813F0 & 0x8000000)
        n = 0xF;
    if (D_58145C == 1 || D_58145F != 1 << g->b8)
        g->h6A = g->h66 = n;
    F_3FE98();
    g->pDBC = g->v1BC;
    g->pDC0 = g->v33C;
    g->pDC4 = g->v4BC;
    g->pDC8 = g->v63C;
    g->pDCC = g->v7BC;
    g->pDD0 = g->v93C;
    g->h1AE = g->h1B0C = g->h1B0E = g->h1B10 = g->hB2 = g->hB4 = g->hB6 = g->hC;
    g->f94 = g->f1AB4 = g->f1AC0 = g->f1ACC = g->f10;
    g->f98 = g->f1AB8 = g->f1AC4 = g->f1AD0 = g->f14;
    g->f9C = g->f1ABC = g->f1AC8 = g->f1AD4 = g->f18;
    a = g->fABC;
    b = g->fB3C;
    c = g->fBBC;
    p = g->pDD4;
    for (j = 0; j < 32; j++, p++) {
        if (j < g->wEA0) {
            *a++ = 1.0f;
            *b++ = p->fC;
            *c++ = p->fC;
        } else {
            *a++ = 0;
            *b++ = 0;
            *c++ = 0;
        }
    }
    if (g->b8 == 0) {
        joint_load(D_3E51A8);
        F_67B80(D_75140, F_5756C);
    } else {
        joint_load(D_3C43A8);
        F_67B80(D_75144, F_575A0);
    }
    stopwatch1_read(D_30E04C);
    stopwatch1_start();
}
