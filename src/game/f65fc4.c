/* FUNC 0x65FC4 0xA4 */
extern float D_580D58;
extern int D_581738;
extern void F_1FC0(void);
extern void F_827C(float);
extern void F_82CC(float);
extern void F_6B3C(int);
extern void F_201C(void);

void F_65FC4(void)
{
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if (D_581738 & 0x80000)
        F_6B3C(0x769);
    if (D_581738 & 0x40000)
        F_6B3C(0x768);
    if (D_581738 & 0x20000)
        F_6B3C(0x767);
    if (D_581738 & 0x10000)
        F_6B3C(0x76a);
    F_201C();
}
