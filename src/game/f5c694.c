/* FUNC 0x5C694 0xCC */
/* RODATA 0xB1110 */
extern unsigned char round_winner;
extern int sko_image_timer;
extern unsigned char D_279653;
extern int vblank_count;
extern void draw_picture(int, short, short, short);
extern void draw_tiles(int, short, short, short, short);

/* Fourteen pictures by their addresses, shown in turn: up to the eighth and back down. */
const int D_B1110[] = {
    0x1A1304, 0x1A1428, 0x1A154C, 0x1A1670, 0x1A1794, 0x1A18B8, 0x1A19DC, 0x1A1B00, 0x1A19DC,
    0x1A18B8, 0x1A1794, 0x1A1670, 0x1A154C, 0x1A1428,
};

/* PLAYER n WIN 2 ROUNDS! with the glowing SUPER K.O. */
void draw_super_ko_win(void)
{
    int buf[14];

    memcpy(buf, D_B1110, 0x38);
    if (!round_winner)
        draw_picture(0x9F, 9, 11, 0);
    else
        draw_picture(0xA0, 9, 11, 0);
    if (sko_image_timer <= 0x60) {
        draw_tiles(buf[D_279653], 15, 22, 31, 0);
        if (vblank_count & 3) {
            if (++D_279653 > 13)
                D_279653 = 0;
        }
    }
}
