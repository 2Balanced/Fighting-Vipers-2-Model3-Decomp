/* FUNC 0x4E6C8 0x2F8 */
/* RODATA 0xA1E30 */
/* DATA 0x2749F4 */
typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[0x4C - 4];
    unsigned char b4C;             /* 0x4C */
    char pad4D[0x5E - 0x4D];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    unsigned int w6C;              /* 0x6C */
    char pad70[4];
    int w74, w78, w7C;             /* 0x74 */
    char pad80[0x90 - 0x80];
    float f90, f94, f98, f9C;      /* 0x90 */
    char padA0[0xB4 - 0xA0];
    short sB4;                     /* 0xB4 */
    char padB6[0xE4 - 0xB6];
    unsigned int wE4;              /* 0xE4 */
    char padE8[0xE6C - 0xE8];
    int wE6C;                      /* 0xE6C */
    char padE70[0x1A2E - 0xE70];
    short s1A2E;                   /* 0x1A2E */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float D_274A00, D_274A04;
extern float sqrt_fast(float);
extern int atan2_angle(float, float);
extern int F_4E9C0(int, short);
extern int F_4EA60(int, int);
extern void F_4F3BC(int, int, short, float);
extern void F_4F45C(void), F_4F4D4(void);
extern void F_4EAA4(int, int, int, short), F_4F078(int, int, int, short);

float D_2749F4 = 1.4;
float D_2749F8 = 0.01;
float D_2749FC = 0.4;

void F_4E6C8(void)
{
    float dist;
    float x1 = g->f94;
    float z1 = g->f9C;
    float x2 = g2->f94;
    float z2 = g2->f9C;
    unsigned int s1 = g->w0;
    unsigned int s2 = g2->w0;
    unsigned int f1 = g->w6C;
    unsigned int f2 = g2->w6C;
    int r = 0;
    short ang;
    float d = (x2 - x1) * (x2 - x1) + (z2 - z1) * (z2 - z1);

    if (d > D_2749F8)
        g->f90 = dist = sqrt_fast(d);
    ang = -atan2_angle(z1 - z2, x1 - x2);
    if ((f1 ^ f2) & 0x8000000) {
        if (dist >= D_2749FC)
            g->sB4 = ang;
    } else {
        if (dist >= D_274A00)
            g->sB4 = ang;
    }
    if (dist >= D_274A04 || !((f1 | f2) & 0x8000000))
        r = F_4E9C0(r, ang);
    else
        r |= g->w74 & 0xC0800000;
    if (f2 & 0x8000) {
        if (f2 & 0x100)
            r |= 0x4000000;
        if (!(r & 0x40000000))
            r |= 0x2000000;
    }
    r = F_4EA60(r, f2);
    F_4F3BC(r, f2, ang, dist);
    F_4F45C();
    if ((((g->wE4 & 0x80000000) >> 10) ^ s1) & 0x200000)
        r |= 0x10000000;
    if (g2->w6C & 0x8000000)
        r |= 0x20000000;
    else if (r < 0)
        r |= 0x20000000;
    else if (g->f90 > D_2749F4) {
        if (g->wE6C == 0)
            r |= 0x20000000;
    }
    if ((((s1 ^ s2) >> 15) ^ f1 ^ f2) & 0x400)
        r |= 0x8000000;
    if (g->b4C == 0x14 && g->s5E == g->s1A2E - 1 && dist <= 1.4)
        F_4F4D4();
    g->w74 = r;
    if (g2->w6C & 1) {
        g->w78 = g->w7C = 0;
    } else {
        F_4EAA4(r, f2, s2, ang);
        F_4F078(r, f2, s2, ang);
    }
}
