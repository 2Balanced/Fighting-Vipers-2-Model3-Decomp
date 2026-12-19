/* FUNC 0x65E70 0x154 */
extern float D_580D58;
extern unsigned char D_2797A8;
extern int D_581738;
extern void F_1FC0(void), F_201C(void);
extern void F_827C(float), F_82CC(float);
extern void F_6B3C(int), F_81F4(int);

void F_65E70(void)
{
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if (D_2797A8 != 0) {
        if (!(D_581738 & 0x8000000))
            F_6B3C(0x6B4);
        F_81F4(0x4000);
        if (!(D_581738 & 0x4000000))
            F_6B3C(0x6B4);
        F_81F4(0x4000);
        if (!(D_581738 & 0x2000000))
            F_6B3C(0x6B4);
        F_81F4(0x4000);
        if (!(D_581738 & 0x1000000))
            F_6B3C(0x6B4);
    } else {
        if ((D_581738 & 0x88000000) == 0x80000000)
            F_6B3C(0x6B4);
        F_81F4(0x4000);
        if ((D_581738 & 0x44000000) == 0x40000000)
            F_6B3C(0x6B4);
        F_81F4(0x4000);
        if ((D_581738 & 0x22000000) == 0x20000000)
            F_6B3C(0x6B4);
        F_81F4(0x4000);
        if ((D_581738 & 0x11000000) == 0x10000000)
            F_6B3C(0x6B4);
    }
    F_201C();
}
