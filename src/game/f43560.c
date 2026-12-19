/* FUNC 0x43560 0xB8 */
typedef struct {
    unsigned short pad;
    unsigned short a;
    unsigned short b;
    unsigned short c;
} Rec;

typedef struct {
    char pad0[0x6C];
    int w6C;
    char pad1[0x4B];
    unsigned char bBB;
    char pad2[0x196C];
    short s1A28;
    short pad3;
    short s1A2C;
    short s1A2E;
    short s1A30;
} Globals;

register Globals *g asm("r14");
extern unsigned char D_580F00;

Rec *F_43560(Rec *p)
{
    g->s1A2C = p->a;
    g->s1A2E = p->b;
    g->s1A30 = p->c;
    g->bBB = 1;
    g->w6C |= 0x40000000;
    if (g->s1A28 < g->s1A2C) {
        if (D_580F00 & 0x20)
            for (;;) ;
        g->s1A2C = g->s1A28;
    }
    if (g->s1A28 < g->s1A2E) {
        if (D_580F00 & 0x20)
            for (;;) ;
        g->s1A2E = g->s1A28;
    }
    if (g->s1A28 < g->s1A30) {
        if (D_580F00 & 0x20)
            for (;;) ;
        g->s1A30 = g->s1A28;
    }
    return p + 1;
}
