/* FUNC 0x424E0 0xD8 */
typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0x374 - 0xE3];
    short s374;                    /* 0x374 */
    unsigned short s376;           /* 0x376 */
    unsigned char b378;            /* 0x378 */
    unsigned char b379;            /* 0x379 */
    char pad37A[0x37C - 0x37A];
    short s37C;                    /* 0x37C */
    void *w380;                    /* 0x380 */
    char pad384[0x1A30 - 0x384];
    unsigned short s1A30;          /* 0x1A30 */
} State;

typedef struct {
    char pad[3];
    unsigned char b3;              /* 0x3 */
    unsigned short s4;             /* 0x4 */
    unsigned short s6;             /* 0x6 */
} Rec;

register State *g asm("r14");
extern State *D_7515C;
extern unsigned int D_58FD4C, D_58FD50;

void F_424E0(short v, int unused, Rec **pp)
{
    Rec *r = *pp;
    int flag;

    D_7515C->b378 = r->b3;
    if (r->s4 == 0) {
        int t = g->s1A30 - 15;
        t -= v;
        D_7515C->s374 = t;
        if (t & 0x8000)
            D_7515C->s374 = 0;
    } else {
        D_7515C->s374 = r->s4;
    }
    D_7515C->s376 = r->s6;
    flag = 0;
    if (!(D_58FD4C & 0x3000000))
        flag = 1;
    else if (!(D_58FD50 & 0x18000))
        flag = 1;
    if ((r->s6 & 1) && flag == 1) {
        D_7515C->b379 = D_7515C->bE2;
        D_7515C->bE2 = 0x1e;
        D_7515C->w380 = g;
        D_7515C->s37C = v;
    }
    r++;
    *pp = r;
}
