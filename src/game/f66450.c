/* FUNC 0x66450 0x15C */
/* RODATA 0xB1E88 */
typedef struct {
    char pad0[0x6DB8];
    float f6DB8[12];               /* 0x6DB8 */
} G;

register G *g asm("r14");

extern short D_5813F4, D_5813F6;
extern float D_580D58;
extern int D_581738;
extern int D_B1C48[], D_B1C5C[];
extern void F_1FC0(void), F_201C(void), F_213C(void);
extern void F_21C0(float *);
extern void F_827C(float), F_82CC(float), F_8188(float);
extern void F_81F4(short);
extern void F_6B3C(int);

void F_66450(void)
{
    unsigned char i;
    unsigned short a;

    F_1FC0();
    F_213C();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    F_21C0(g->f6DB8);
    a = D_5813F6 + 0x4000;
    if (D_5813F4 + 0x4000 > 0x8000)
        F_81F4(0x8000);
    for (i = 0; i < 4; i++) {
        if (!(D_581738 & D_B1C5C[i]) & (a < 0x8000)) {
            F_1FC0();
            F_8188(-6.0f);
            F_6B3C(0x773);
            if (!(D_581738 & D_B1C48[i]) & (a > 0x4000))
                F_6B3C(0x825);
            F_201C();
        }
        F_81F4(0x4000);
        a -= 0x4000;
    }
    F_201C();
}
