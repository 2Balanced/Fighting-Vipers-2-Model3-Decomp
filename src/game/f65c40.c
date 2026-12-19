/* FUNC 0x65C40 0x104 */
extern float D_580D58;
extern int D_581738;
extern void F_1FC0(void), F_201C(void);
extern void F_827C(float), F_82CC(float);
extern void F_6B3C(int);

void F_65C40(void)
{
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if (!(D_581738 & 0x8000000))
        F_6B3C(0x6A1);
    if (!(D_581738 & 0x4000000))
        F_6B3C(0x6A8);
    if (!(D_581738 & 0x2000000))
        F_6B3C(0x6A6);
    if (!(D_581738 & 0x1000000))
        F_6B3C(0x6A3);
    if (!(D_581738 & 0x8000)) {
        F_6B3C(0x8D2);
        F_6B3C(0x8D7);
    }
    if (!(D_581738 & 0x4000))
        F_6B3C(0x8D5);
    if (!(D_581738 & 0x2000)) {
        F_6B3C(0x8D4);
        F_6B3C(0x8D6);
    }
    if (!(D_581738 & 0x1000))
        F_6B3C(0x8D3);
    F_201C();
}
