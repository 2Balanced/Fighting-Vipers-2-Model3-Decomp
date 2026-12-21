/* FUNC 0x5EA98 0x94 */
/* RODATA 0xB1528 */
extern unsigned char D_279653;
extern int vblank_count;
extern int draw_tiles(int, int, int, int, int);

/* Fourteen pictures by their addresses, shown in turn: up to the eighth and back down. */
const int D_B1528[] = {
    0x1A0F64, 0x1A0FD8, 0x1A104C, 0x1A10C0, 0x1A1134, 0x1A11A8, 0x1A121C, 0x1A1290, 0x1A121C,
    0x1A11A8, 0x1A1134, 0x1A10C0, 0x1A104C, 0x1A0FD8,
};

/* Draws the glowing sign SUPER K.O. over two discs, on the page that explains the super K.O. */
void draw_super_ko_discs(void)
{
    int buf[14];

    memcpy(buf, D_B1528, 0x38);
    draw_tiles(buf[D_279653], 0x25, 0x1a, 0x20, 0);
    if (vblank_count & 3) {
        D_279653++;
        if ((D_279653 & 0xFF) > 0xd)
            D_279653 = 0;
    }
}
