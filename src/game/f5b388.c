/* FUNC 0x5B388 0xD0 */
/* RODATA 0xB1078 */
/* DATA 0x279632 */
typedef struct {
    char pad0[0xA];
    short a;                          /* 0xA */
    short b;                          /* 0xC */
    char padC[0x10 - 0xE];
    float c;                          /* 0x10 */
    float d;                          /* 0x14 */
    float e;                          /* 0x18 */
    char pad1C[0xE2 - 0x1C];
    unsigned char f;                  /* 0xE2 */
    char padE3[0x29A - 0xE3];
    short g;                          /* 0x29A */
} Obj;

extern Obj *D_7515C;
extern short D_5813F6, D_5813F4;
extern float D_581134, D_5810FC, D_581158;
extern int D_5810C0;
extern void F_5024C(int, int, int);

unsigned char D_279632 = 0;
/* F_596A8 clears these, nothing reads them. */
unsigned char D_279633 = 0, D_279634 = 0, D_279635 = 0, D_279636 = 0;

void F_5B388(void)
{
    Obj *o = D_7515C;
    float c, d, e, f1, f2, f3;

    c = 0.0f;
    d = 0.1f;
    e = 3.1f;
    f1 = 1.0f;
    f2 = 1.0f;
    f3 = 0.8f;
    D_279632 = 0;
    o->d = d;
    o->e = e;
    o->a = 0;
    o->b = 0;
    o->g = 0x2000;
    o->f = 0;
    D_5813F6 = 0x4000;
    D_5813F4 = 0x4000;
    D_581134 = f3;
    o->c = c;
    D_5810FC = f1;
    D_581158 = f2;
    F_5024C(-0x4000, -0x4000, 0);
    D_5810C0 |= 0x7000000;
}
