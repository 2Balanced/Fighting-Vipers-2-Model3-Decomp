/* FUNC 0x5D690 0x15C */
extern int *player0_ptr, *player1_ptr;
extern int frame_count, win_streak;
extern unsigned char who_plays;
extern unsigned short tiles_super_ko[];
extern void erase_tiles(short, short, short, short, short);
extern void draw_tiles(unsigned short *, short, short, short, short);

/* The blinking SUPER K.O. ! of each fighter who can do it. */
void draw_super_ko_signs(void)
{
    int *p;

    p = player0_ptr;
    if ((*p & 0x4000800) == 0x800) {
        erase_tiles(0x1E, 2, 0, 1, 0);
        if ((frame_count & 0x1F) <= 0x18)
            draw_tiles(tiles_super_ko, 0x2E, 6, 1, 0);
        else
            erase_tiles(0x18, 2, 5, 1, 0);
    } else if (who_plays == 1 || (who_plays == 3 && win_streak == 0))
        erase_tiles(0x18, 2, 5, 1, 0);
    p = player1_ptr;
    if ((*p & 0x4000800) == 0x800) {
        if ((frame_count & 0x1F) <= 0x18)
            draw_tiles(tiles_super_ko, 0x2E, 0x23, 1, 0);
        else
            erase_tiles(0x18, 2, 0x23, 1, 0);
    } else if (who_plays == 2 || (who_plays == 3 && win_streak == 0))
        erase_tiles(0x18, 2, 0x23, 1, 0);
}
