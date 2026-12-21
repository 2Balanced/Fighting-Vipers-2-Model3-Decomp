/* FUNC 0x5E968 0x130 */
/* RODATA 0xB1508 */
extern unsigned short tiles_rank_master[], tiles_rank_super_a[], tiles_rank_a[], tiles_rank_b[],
    tiles_rank_c[], tiles_rank_d[], tiles_rank_e[], tiles_rank_f[];
extern unsigned char who_plays, survival_mode;
extern int vipers_rank;
extern void draw_tiles(unsigned short *, short, short, short, short);

/* YOU ARE n RANK VIPER, by the points (vipers_rank in the debug window). */
void draw_viper_rank(void)
{
    unsigned short *a[8] = {
        tiles_rank_master,
        tiles_rank_super_a,
        tiles_rank_a,
        tiles_rank_b,
        tiles_rank_c,
        tiles_rank_d,
        tiles_rank_e,
        tiles_rank_f,
    };
    int n = 7;

    if (who_plays != 3 && survival_mode == 0) {
        if (vipers_rank >= 60)
            n = 0;
        else if (vipers_rank >= 55)
            n = 1;
        else if (vipers_rank >= 46)
            n = 2;
        else if (vipers_rank >= 36)
            n = 3;
        else if (vipers_rank >= 25)
            n = 4;
        else if (vipers_rank >= 14)
            n = 5;
        else if (vipers_rank >= 8)
            n = 6;
        draw_tiles(a[n], 0x2C, 0x14, 2, 0);
    }
}
