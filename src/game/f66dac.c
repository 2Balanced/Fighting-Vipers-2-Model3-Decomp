/* FUNC 0x66DAC 0xA8 */
extern int D_581738;
extern void F_1FC0(void);
extern void F_6B3C(int);
extern void F_201C(void);

void F_66DAC(void)
{
    F_1FC0();
    if (D_581738 < 0)
        F_6B3C(0x953);
    if (D_581738 & 0x80000)
        F_6B3C(0x955);
    if (D_581738 & 0x40000)
        F_6B3C(0x951);
    if (D_581738 & 0x20000000)
        F_6B3C(0x952);
    if (D_581738 & 0x20000)
        F_6B3C(0x950);
    if (D_581738 & 0x10000)
        F_6B3C(0x954);
    F_201C();
}
