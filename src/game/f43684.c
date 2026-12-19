/* FUNC 0x43684 0xB4 */
typedef struct {
    int w0;                                    /* 0x0 */
    char pad0[0x19E8 - 0x4];
    int w19E8;                                 /* 0x19E8 */
    char pad1[0x1A5E - 0x19EC];
    short s1A5E;                               /* 0x1A5E */
    char pad2[0x1A6A - 0x1A60];
    short s1A6A;                               /* 0x1A6A */
    char pad3[0x1A70 - 0x1A6C];
    unsigned char b1A70;                       /* 0x1A70 */
    unsigned char b1A71;                       /* 0x1A71 */
    char pad4[0x1A74 - 0x1A72];
    unsigned char b1A74;                       /* 0x1A74 */
    unsigned char b1A75;                       /* 0x1A75 */
    unsigned char b1A76;                       /* 0x1A76 */
    char pad5[0x1A80 - 0x1A77];
    unsigned char b1A80;                       /* 0x1A80 */
    unsigned char b1A81;                       /* 0x1A81 */
    unsigned char b1A82;                       /* 0x1A82 */
    char pad6[0x1A86 - 0x1A83];
    unsigned char b1A86;                       /* 0x1A86 */
    char pad7[0x5DE0 - 0x1A87];
    int w5DE0;                                 /* 0x5DE0 */
    char pad8[0x5FAC - 0x5DE4];
    int w5FAC;                                 /* 0x5FAC */
} Globals;

typedef struct {
    char pad0[0x1];
    unsigned char b1;
    unsigned char b2;
    unsigned char b3;
    unsigned short s4;
    unsigned short s6;
    int w8;
    unsigned char bC;
    unsigned char bD;
    unsigned char bE;
    unsigned char bF;
    unsigned char b10;
    char pad[0x14 - 0x11];
} Rec;

register Globals *g asm("r14");
extern unsigned char D_7ABD4[];

Rec *F_43684(Rec *p)
{
    g->b1A74 = p->b1;
    g->b1A75 = p->b2;
    g->b1A86 = p->b3;
    g->b1A70 = p->b3;
    g->s1A5E = p->s4;
    g->s1A6A = -p->s6;
    g->w19E8 = p->w8;
    g->b1A71 = p->bC;
    g->b1A76 = p->bD;
    g->b1A80 = p->bE;
    g->b1A81 = p->bF;
    g->b1A82 = p->b10;
    g->w5DE0++;
    if (g->w0 & 0x2000000) {
        if (g->w5FAC & 0x20) {
            if ((unsigned int)(g->b1A74 - 0x2b) > 1)
                g->b1A74 = D_7ABD4[g->b1A74];
        } else {
            g->b1A74 = D_7ABD4[g->b1A74];
        }
    }
    return p + 1;
}
