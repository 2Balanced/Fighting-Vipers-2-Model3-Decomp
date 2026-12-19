/* FUNC 0x5E010 0x12C */
/* RODATA 0xB13F4 */
extern unsigned short D_2611D8[];
extern unsigned short D_212670[], D_2127C4[], D_212AF8[], D_21301C[], D_2135A0[], D_213A94[], D_214068[], D_21455C[], D_214940[], D_215284[];
extern void F_3BC18(unsigned short *, short, short, short, short);
extern void F_3B498(void);

void F_5E010(signed char n)
{
    unsigned short *a[11] = {
        D_212670,
        D_2127C4,
        D_212AF8,
        D_21301C,
        D_2135A0,
        D_213A94,
        D_214068,
        D_21455C,
        D_21455C,
        D_214940,
        D_215284,
    };
    short x[11] = { 0x11, 0x10, 0x10, 0xE, 0xE, 0xC, 0xF, 0xE, 0xE, 0xD, 0xA };
    short y[11] = { 0x15, 0x10, 0xC, 0xD, 0xE, 0xE, 0xE, 0x11, 0x11, 0x7, 0x15 };

    F_3BC18(D_2611D8, 0xF, 0, 0, 2);
    F_3B498();
    F_3BC18(a[n - 1], 0x13, x[n - 1], y[n - 1], 0);
}
