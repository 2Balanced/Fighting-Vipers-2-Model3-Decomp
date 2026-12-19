/* FUNC 0x65D44 0x12C */
extern void F_1FC0(void);
extern void F_827C(float);
extern void F_82CC(float);
extern void F_6B3C(int);
extern void F_201C(void);
extern float D_580D58;
extern int D_581738;
extern unsigned char D_2797A8;

void F_65D44(void)
{
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if (D_2797A8 | (D_581738 & 0x80000000)) {
        F_6B3C(0x8c8);
        F_6B3C(0x8c9);
    }
    if (!(D_581738 & 0x8000000))
        F_6B3C(0x70e);
    if (!(D_581738 & 0x4000000))
        F_6B3C(0x70b);
    if (!(D_581738 & 0x2000000))
        F_6B3C(0x70f);
    if (!(D_581738 & 0x1000000))
        F_6B3C(0x711);
    if (!(D_581738 & 0x8000)) {
        F_6B3C(0x796);
        F_6B3C(0x78f);
    }
    if (!(D_581738 & 0x4000))
        F_6B3C(0x788);
    if (!(D_581738 & 0x2000)) {
        F_6B3C(0x7a5);
        F_6B3C(0x784);
    }
    if (!(D_581738 & 0x1000))
        F_6B3C(0x7ae);
    F_201C();
}
