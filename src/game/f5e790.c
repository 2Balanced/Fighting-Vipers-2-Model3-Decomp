/* FUNC 0x5E790 0x190 */
/* RODATA 0xB1498 */
extern unsigned short tiles_staff_0[], tiles_staff_1[], tiles_staff_2[], tiles_staff_3[], tiles_staff_4[];
extern unsigned short tiles_staff_5[], tiles_staff_6[], tiles_staff_7[], tiles_staff_8[], tiles_staff_9[];
extern void draw_picture_clipped(int, short, short);
extern void draw_tiles_clipped();

/* A name (n up to 15) or a page of the staff (from 21 on) at (x, y); it may be partly beyond the
   screen. */
void draw_ending_text(unsigned char n, short x, short y)
{
    unsigned short a[16] = {
        0xBE, 0xC0, 0xC3, 0xC4, 0xC6, 0xC8, 0xCA, 0xCC,
        0xCE, 0xCE, 0xD0, 0xD2, 0xC1, 0xD4, 0xD6, 0xCE
    };
    short b[10] = { 17, 16, 16, 14, 14, 12, 15, 14, 13, 10 };
    short c[10] = { 21, 16, 12, 13, 14, 14, 14, 17, 7, 21 };
    unsigned short *d[10] = {
        tiles_staff_0, tiles_staff_1, tiles_staff_2, tiles_staff_3, tiles_staff_4,
        tiles_staff_5, tiles_staff_6, tiles_staff_7, tiles_staff_8, tiles_staff_9
    };

    if (n <= 0xF)
        draw_picture_clipped(a[n], x, y);
    else {
        unsigned char k = n - 0x15;

        draw_tiles_clipped(d[k], 0x16, x + b[k], y + c[k]);
    }
}
