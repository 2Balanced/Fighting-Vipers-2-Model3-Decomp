/* FUNC 0x4CD90 0x88 */
typedef struct {
    int w0;                                 /* 0x0 */
    char pad0[0x4C - 0x4];
    int w4C;                                /* 0x4C */
    char pad1[0x6C - 0x50];
    unsigned int w6C;                       /* 0x6C */
    char pad2[0xBA - 0x70];
    unsigned char bBA;                      /* 0xBA */
    char pad3[0x19C - 0xBB];
    unsigned short w19C;                    /* 0x19C */
} G;

typedef struct {
    char pad0[0x5C];
    unsigned short w5C;                     /* 0x5C */
    char pad1[0x1AE8 - 0x5E];
    int w1AE8;                              /* 0x1AE8 */
} H;

register G *g asm("r14");
register H *h asm("r15");

extern void F_491F0(void);

void F_4CD90(void)
{
    switch (g->bBA) {
    case 0:
        g->w19C = h->w5C;
        g->bBA = 1;
    case 1:
        if ((h->w1AE8 & 0x800000) && h->w5C == g->w19C) {
            g->w0 |= 0x80000;
            F_491F0();
        } else {
            g->w4C = 0;
            g->w6C &= 0x7FFFFFFF;
        }
        break;
    }
}
