/* FUNC 0x48B30 0x58 */
typedef struct {
    char pad[0x4C];
    int cur;                         /* 0x4C */
    char pad2[0x84 - 0x50];
    int other;                       /* 0x84 */
    char pad3[0x1A2 - 0x88];
    unsigned short kind;             /* 0x1A2 */
} G;

typedef struct {
    char pad[8];
    unsigned short v;
} Rec;

register G *g asm("r14");

extern Rec *F_411CC(unsigned short a, unsigned char b);

void F_48B30(int a, int b)
{
    Rec *r;

    if ((r = F_411CC(a, 3)) != 0)
        g->kind = r->v;
    g->cur = a;
    g->other = b;
}
