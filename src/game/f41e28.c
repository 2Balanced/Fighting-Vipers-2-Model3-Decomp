/* FUNC 0x41E28 0xA4 */
typedef struct {
    short h0;                        /* 0x0 */
    unsigned char pad0[2];           /* 0x2 */
    unsigned char b4;                /* 0x4 */
    unsigned char b5;                /* 0x5 */
    short h6;                        /* 0x6 */
    unsigned char pad1[4];           /* 0x8 */
} Src;

typedef struct {
    int flags;                       /* 0x0 */
    short a;                         /* 0x4 */
    short b;                         /* 0x6 */
    unsigned char c;                 /* 0x8 */
    unsigned char d;                 /* 0x9 */
    short g;                         /* 0xA */
    short e;                         /* 0xC */
    short f;                         /* 0xE */
} Dst;

typedef struct {
    unsigned char pad0[0xB8];
    unsigned char bB8;               /* 0xB8 */
    unsigned char pad1[0xF44 - 0xB9];
    int wF44;                        /* 0xF44 */
    unsigned char pad2[0x6080 - 0xF48];
    Dst d6080;                       /* 0x6080 */
    Dst d6090;                       /* 0x6090 */
} Globals;

register Globals *g asm("r14");

void F_41E28(int a, int b, void **pp)
{
    Src *src = *(Src **)pp;
    Dst *dst;
    int flags;
    int v;

    if (src->b4 == 1)
        dst = &g->d6080;
    else
        dst = &g->d6090;

    flags = dst->flags;
    if (g->wF44 & 4)
        flags &= 0xEFFFFFFF;
    else
        flags |= 0x10000000;

    if (g->bB8 == 0 && src->b5 == 7)
        flags |= 0x08000000;
    else
        flags &= 0xF7FFFFFF;

    flags |= 0x80000000;
    dst->flags = flags;

    dst->a = src->h0;
    dst->b = src->h6;
    dst->f = src->b5;
    v = src->b5;
    src++;
    dst->c = 0;
    dst->d = 0;
    dst->g = 0;
    dst->e = v;
    *pp = src;
}
