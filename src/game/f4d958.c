/* FUNC 0x4D958 0x2A0 */
/* RODATA 0xA1DC0 */
typedef struct {
    char pad0[6];
    unsigned short h6, h8;         /* 0x6 */
    char padA[0x36 - 0xA];
    unsigned short h36, h38, h3A, h3C, h3E, h40; /* 0x36 */
    char pad42[0x5A - 0x42];
    unsigned short h5A, h5C, h5E, h60; /* 0x5A */
    char pad62[0xE2 - 0x62];
    unsigned short hE2, hE4, hE6, hE8, hEA; /* 0xE2 */
} Moves;

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[0x4C - 4];
    unsigned int w4C;              /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    unsigned int w6C, w70, w74;    /* 0x6C */
    char pad78[0x8C - 0x78];
    Moves *p8C;                    /* 0x8C */
    char pad90[0xBA - 0x90];
    unsigned char bBA;             /* 0xBA */
    char padBB[0x1A28 - 0xBB];
    short s1A28;                   /* 0x1A28 */
    char pad1A2A[0x1A30 - 0x1A2A];
    short s1A30;                   /* 0x1A30 */
} G;

register G *g asm("r14");

extern void F_42E38(unsigned short);
extern unsigned char F_4DDB4(short, short);
extern void F_4DBF8(unsigned char, unsigned char);

void F_4D958(void)
{
    unsigned int w = g->w4C;
    Moves *p = g->p8C;
    unsigned char kind = ((unsigned char *)&g->w4C)[1] & 0xF;
    unsigned char b21 = (w >> 21) & 1;
    int hit = (w >> 20) & 1;
    int b20 = hit;
    unsigned char b22 = (w >> 22) & 1;
    int back = (g->w6C >> 2) & 1;
    unsigned short n;

    switch (g->bBA) {
    case 0:
        n = 0;
        switch (kind) {
        case 1:
            if (back) {
                if (b21)
                    n = p->hE6;
                else
                    n = p->hE2;
                if (b20) {
                    if (g->w74 & 0x20000000) {
                        n = p->hEA;
                    } else {
                        g->w4C = 0x32810000;
                        F_42E38(p->hE2);
                        g->bBA = 1;
                        return;
                    }
                }
            } else {
                if (b21)
                    n = p->h38;
                else if (g->w0 & 0x800000)
                    n = p->h6;
                else
                    n = p->h36;
                if (b22) {
                    if (F_4DDB4(g->s1A30, g->s1A28) != 0) {
                        w &= ~0x400000;
                        g->w4C = w;
                    } else {
                        if (g->s5E < g->s1A28)
                            return;
                        g->w4C = 0;
                    }
                }
                if (b20) {
                    if (g->w74 & 0x20000000) {
                        n = p->h5A;
                    } else {
                        g->w4C = 0x32810000;
                        n = p->h36;
                    }
                }
            }
            break;
        case 3:
            if (back) {
                if (b21)
                    n = p->hE8;
                else if (g->w0 & 0x800000)
                    n = p->h8;
                else
                    n = p->hE4;
            } else {
                if (b21)
                    n = p->h3C;
                else
                    n = p->h3A;
                if (b22) {
                    if (F_4DDB4(g->s1A30, g->s1A28) != 0) {
                        w &= ~0x400000;
                        g->w4C = w;
                    }
                    if (g->s5E < g->s1A28)
                        return;
                    g->w4C = 0;
                }
                if (b20)
                    n = p->h60;
            }
            break;
        case 5:
            n = p->h3E;
            break;
        case 6:
            n = p->h40;
            break;
        }
        if (n != 0) {
            F_42E38(n);
            g->bBA = 1;
        }
        if (b21 && b20) {
            g->s5E = 10;
            g->f58 = 10.0f;
        }
        break;
    case 1:
        switch (kind) {
        case 1:
            F_4DBF8(1, b20);
            break;
        case 3:
            F_4DBF8(0, b20);
            break;
        }
        break;
    }
}
