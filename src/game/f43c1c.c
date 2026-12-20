/* FUNC 0x43C1C 0xA0 */
typedef struct {
    int w0;                          /* 0x0 */
    char pad0[8];
    unsigned short s1A0C;            /* 0xC */
    char pad1[2];
    float f10;                       /* 0x10 */
    float f14;                       /* 0x14 */
    float f18;                       /* 0x18 */
    char pad2[0x50];
    int w6C;                         /* 0x6C */
    char pad3[0x28];
    float f98;                       /* 0x98 */
    char pad4[0x19D6];
    unsigned char b1A72;             /* 0x1A72 */
    char pad5[0x4775];
    float f61E8;                     /* 0x61E8 */
    float f61EC;                     /* 0x61EC */
    float f61F0;                     /* 0x61F0 */
} Globals;

register Globals *g asm("r14");

extern float D_58172C[2];
extern void rotate_2d_to_scratch(float, float, int);

void F_43C1C(int a, int b)
{
    if (a & 0x20000000) {
        if (!(g->b1A72 & 1)) {
            rotate_2d_to_scratch(g->f61E8, g->f61F0, g->s1A0C);
            g->f10 -= D_58172C[0];
            g->f18 -= D_58172C[1];
        }
        a &= 0xDFFFFFFF;
        b &= 0xF7FFFFFF;
        g->w0 = a;
        g->w6C = b;
        g->f61EC = g->f98 - g->f14;
    }
}
