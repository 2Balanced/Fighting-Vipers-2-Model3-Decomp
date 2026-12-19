/* FUNC 0x473E4 0x18C */
/* RODATA 0xA1700 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0xAC];
    float fAC, fB0, fB4, fB8;      /* 0xAC */
} Obj;

typedef struct {
    char pad0[0xDD8];
    float x, y, z;                 /* 0xDD8 */
    char padDE4[0xE98 - 0xDE4];
    int wE98;                      /* 0xE98 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern void F_47C54(Player *);
extern void F_47BA8(Player *, float, float, float);

void F_473E4(Vec *a, Vec *b)
{
    int p = g->wE98;
    int q = g2->wE98;
    float zero = 0;

    if ((p != 0 && q != 0) || (p == 0 && q == 0)) {
        a->x = g->x;
        a->z = g->z;
        b->x = g2->x;
        b->z = g2->z;
        F_47C54(g);
        F_47C54(g2);
    } else if (p != 0) {
        g2->x -= g->x;
        g2->z -= g->z;
        b->x = g2->x;
        b->z = g2->z;
        g->x = zero;
        g->z = zero;
        a->x = zero;
        a->z = zero;
        F_47BA8(g, g->x, g->y, g->z);
        F_47BA8(g2, g2->x, g2->y, g2->z);
    } else if (q != 0) {
        g->x -= g2->x;
        g->z -= g2->z;
        a->x = g->x;
        a->z = g->z;
        g2->x = zero;
        g2->z = zero;
        b->x = zero;
        b->z = zero;
        F_47BA8(g, g->x, g->y, g->z);
        F_47BA8(g2, g2->x, g2->y, g2->z);
    }
    cur->fAC += g->x;
    cur->fB0 += g->z;
    cur->fB4 += g2->x;
    cur->fB8 += g2->z;
}
