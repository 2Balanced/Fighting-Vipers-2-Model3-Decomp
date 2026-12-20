/* FUNC 0x417B8 0xF8 */
/* Script command: when the two arguments are equal and nothing pauses play,
   turns the angle at 6 by the one at 0xC (negated when 0x2000000 is set) and
   sets the speeds from it: 0x1C = f8 * sin_angle(angle), 0x20 = fC * D_5813E8,
   0x24 = f8 * cos_angle(angle). */
typedef struct {
    char pad0[6];
    unsigned short f6;      /* 0x6 */
    float f8;               /* 0x8 */
    float fC;               /* 0xC */
} Entry;

typedef struct {
    int w0;                 /* 0x0 */
    char pad4[8];
    short s_C;              /* 0xC */
    char padE[0xE];
    float f1C;              /* 0x1C */
    float f20;              /* 0x20 */
    float f24;              /* 0x24 */
    char pad28[0x44];
    int w6C;                /* 0x6C */
} G;

register G *g asm("r14");

extern int D_58FD4C, D_58FD50;
extern float D_5813E8;
extern float sin_angle(int);
extern float cos_angle(int);
extern void F_43BD8(int, int);

void F_417B8(short a, short b, Entry **pp)
{
    Entry *p;
    short v;
    float x, y, z;

    p = *pp;
    if (a == b && !(D_58FD4C & 0xC0000) && !(D_58FD50 & 0x18000)) {
        v = -p->f6;
        if (g->w0 & 0x2000000)
            v = -v;
        v += g->s_C;
        x = p->f8 * sin_angle(v);
        y = p->fC * D_5813E8;
        z = p->f8 * cos_angle(v);
        g->f1C = x;
        g->f20 = y;
        g->f24 = z;
        F_43BD8(g->w0, g->w6C);
    }
    p++;
    *pp = p;
}
