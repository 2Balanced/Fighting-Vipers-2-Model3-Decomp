/* FUNC 0x410BC 0x110 */
/* RODATA 0xA1518 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x48 - 4];
    union {
        int w;
        unsigned char b[4];
    } u48, u4C;                    /* 0x48 */
    int w50, w54;                  /* 0x50 */
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x1A4 - 0x60];
    short s1A4;                    /* 0x1A4 */
    char pad1A6[0x1A46 - 0x1A6];
    short s1A46;                   /* 0x1A46 */
} Player;

register Player *g asm("r14");

void F_410BC(void)
{
    int a = g->w50;
    int b = g->u48.w;
    int c = g->w54;
    unsigned char k;

    if (a != 0) {
        g->u48.w = a;
        g->w54 = 0;
        return;
    }
    if (c != 0 && g->s5E >= g->s1A4) {
        g->u48.w = c;
        g->w54 = a;
        g->s1A4 = 0;
        return;
    }
    k = g->u48.b[0];
    switch (k) {
    case 0x17:
        g->w54 = b;
        g->u48.w = 0;
        g->s1A4 = g->s1A46 - 1;
        return;
    case 0x1B:
        g->f58 += 3.0;
        g->u48.w = 0;
        g->s5E += 3;
        return;
    default:
        if (g->w0 & 0x8000000) {
            if (k != 0xB && k != 0x1D) {
                if (g->u4C.b[0] != 0x29 && g->u4C.b[0] != 0x2A) {
                    g->u48.w = 0;
                    return;
                }
            }
        }
        if (b == 0)
            g->w54 = b;
    }
}
