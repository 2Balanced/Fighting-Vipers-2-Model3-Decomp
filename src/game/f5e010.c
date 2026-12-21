/* FUNC 0x5E010 0x12C */
/* RODATA 0xB13F4 */
extern unsigned short tiles_staff_back[];
extern unsigned short tiles_staff_0[], tiles_staff_1[], tiles_staff_2[], tiles_staff_3[], tiles_staff_4[],
    tiles_staff_5[], tiles_staff_6[], tiles_staff_7[], tiles_staff_8[], tiles_staff_9[];
extern void draw_tiles(unsigned short *, short, short, short, short);
extern void clear_text_layer(void);

/* Page n of the staff at the end of the game. */
void draw_staff_page(signed char n)
{
    unsigned short *a[11] = {
        tiles_staff_0,
        tiles_staff_1,
        tiles_staff_2,
        tiles_staff_3,
        tiles_staff_4,
        tiles_staff_5,
        tiles_staff_6,
        tiles_staff_7,
        tiles_staff_7,
        tiles_staff_8,
        tiles_staff_9,
    };
    short x[11] = { 0x11, 0x10, 0x10, 0xE, 0xE, 0xC, 0xF, 0xE, 0xE, 0xD, 0xA };
    short y[11] = { 0x15, 0x10, 0xC, 0xD, 0xE, 0xE, 0xE, 0x11, 0x11, 0x7, 0x15 };

    draw_tiles(tiles_staff_back, 0xF, 0, 0, 2);
    clear_text_layer();
    draw_tiles(a[n - 1], 0x13, x[n - 1], y[n - 1], 0);
}
