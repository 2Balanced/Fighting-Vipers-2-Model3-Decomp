/* FUNC 0x5E010 0x12C */
/* RODATA 0xB13F4 */
extern unsigned short D_2611D8[];
extern unsigned short D_212670[], D_2127C4[], D_212AF8[], D_21301C[], D_2135A0[], D_213A94[], D_214068[], D_21455C[], D_214940[], D_215284[];
extern void draw_tiles(unsigned short *, short, short, short, short);
extern void clear_text_layer(void);

/* Page n of the staff at the end of the game. */
void draw_staff_page(signed char n)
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

    draw_tiles(D_2611D8, 0xF, 0, 0, 2);
    clear_text_layer();
    draw_tiles(a[n - 1], 0x13, x[n - 1], y[n - 1], 0);
}
