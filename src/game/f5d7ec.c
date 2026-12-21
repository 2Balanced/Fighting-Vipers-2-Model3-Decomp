/* FUNC 0x5D7EC 0x12C */
extern int *player0_ptr, *player1_ptr;
extern int frame_count;
extern unsigned char who_plays;
extern unsigned short tiles_super_ko[];
extern void draw_tiles(unsigned short *, short, short, short, short);
extern void erase_tiles(short, short, short, short, short);

/* The blinking SUPER K.O. ! in the survival mode. */
void draw_super_ko_signs_survival(void)
{
    int *p;

    p = player0_ptr;
    if ((*p & 0x4000800) == 0x800) {
        erase_tiles(0x1e, 2, 0, 1, 0);
        if ((frame_count & 0x1f) <= 0x18)
            draw_tiles(tiles_super_ko, 0x2e, 6, 1, 0);
        else
            erase_tiles(0x18, 2, 5, 1, 0);
    } else if (who_plays == 2) {
        erase_tiles(0x18, 2, 5, 1, 0);
    }
    p = player1_ptr;
    if ((*p & 0x4000800) == 0x800) {
        if ((frame_count & 0x1f) <= 0x18)
            draw_tiles(tiles_super_ko, 0x2e, 0x23, 1, 0);
        else
            erase_tiles(0x18, 2, 0x23, 1, 0);
    } else if (who_plays == 1) {
        erase_tiles(0x18, 2, 0x23, 1, 0);
    }
}
