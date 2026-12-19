/* FUNC 0x67584 0x158 */
/* RODATA 0xB2060 */
extern int D_5819F8, D_581738;
extern float D_580D58;
extern int D_B1C34[];
extern void F_1FC0(void), F_201C(void), F_213C(void);
extern void F_827C(float), F_82CC(float);
extern void F_2610(float, float, float);
extern void F_81F4(short), F_81B0(short);
extern void F_6B3C(int);

void F_67584(void)
{
    float m[24];
    unsigned char i;
    int c;
    int a = -0x6000;
    short t = (D_5819F8 & 0x3FF) - 0x200;

    t = abs(t);
    F_1FC0();
    F_213C();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    for (i = 0; i < 4; i++) {
        F_1FC0();
        if (D_581738 & D_B1C34[i]) {
            int b = 0x4000 - t * 16;

            F_1FC0();
            F_2610(-7.0f, 8.2f, -7.0f);
            F_81F4(a);
            F_81B0(b);
            F_6B3C(0x14AF);
            F_201C();
        }
        c = 0x4000 + t * 16;
        F_2610(-8.4f, -0.8f, -8.4f);
        F_81F4(a);
        F_81B0(c);
        F_6B3C(0x14AF);
        F_201C();
        F_81F4(0x4000);
    }
    F_201C();
}
