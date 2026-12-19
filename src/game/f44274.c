/* FUNC 0x44274 0xA8 */
typedef struct {
    short *a;    /* 0x00 */
    short *b;    /* 0x04 */
} B;

typedef struct {
    char pad[0x38];
    B **f38;     /* 0x38 */
} A;

typedef struct {
    char pad0[0xB8];
    int wB8;                          /* 0xB8 */
    char pad1[0xF44 - 0xBC];
    int wF44;                         /* 0xF44 */
    char pad2[0x6078 - 0xF48];
    signed char b6078;                /* 0x6078 */
    signed char b6079;                /* 0x6079 */
    char pad3[0x60B4 - 0x607A];
    int w60B4;                        /* 0x60B4 */
} Globals;

register Globals *g asm("r14");

extern A *D_7FA08;
extern unsigned char D_580F00;
extern void F_44354(void *);

void F_44274(A *p)
{
    B *b;
    short *s;

    if ((g->wB8 & ~0xFFFF) == 0x0E010000)
        p = D_7FA08;
    b = *p->f38;
    if (g->wF44 & 4)
        s = b->b;
    else
        s = b->a;
    F_44354(p);
    g->w60B4 = s[g->b6078];
    if (!(g->b6079 & 0x80) && (D_580F00 & 0x80))
        g->w60B4 = s[g->b6079];
}
