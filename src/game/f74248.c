/* FUNC 0x74248 0x110 */
/* RODATA 0xB428C */
typedef struct {
    short h0, h2;                  /* 0x0 */
    float f4;                      /* 0x4 */
} Rec;

typedef struct {
    char pad0[0x10];
    Rec *p10;                      /* 0x10 */
} Arg;

typedef struct {
    float f0;                      /* 0x0 */
    short h4, h6;                  /* 0x4 */
} Def;

extern unsigned char D_580DCC;
extern unsigned char D_580F00;
extern float D_580DD4, D_580E14, D_5817E8;
extern short D_580DCE, D_580DD0;
extern float D_292900;
extern short D_292904, D_292906;
extern char D_5809E0[];
extern void F_1FC0(void), F_213C(void), F_201C(void);
extern void F_81F4(short), F_81B0(short);
extern void F_8DA4(void *, float, float, float);

void F_74248(Arg *a)
{
    Rec *r = &a->p10[D_580DCC];

    F_1FC0();
    F_213C();
    if (!(D_580F00 & 1)) {
        D_580DD4 = D_5817E8;
        D_580E14 = r->f4;
        F_81F4(D_580DD0 = r->h2);
        F_81B0(D_580DCE = r->h0);
    } else {
        D_580DD4 = D_5817E8;
        D_580E14 = D_292900;
        F_81F4(D_580DD0 = D_292906);
        F_81B0(D_580DCE = D_292904);
    }
    F_8DA4(D_5809E0, 0, 0, 1.0f);
    F_201C();
}
