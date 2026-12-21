/* FUNC 0x60420 0x164 */
/* RODATA 0xB16E0 */
extern unsigned char entry_players, random_chara, survival_mode;
extern unsigned char entry_cursors[2];
extern signed char entry_costumes[2];
extern int entry_timer;
extern unsigned short tiles_random_mode[];
extern signed char fighter_at_cursor(signed char);
extern void erase_picture(int, short, short, short);
extern void draw_picture(int, short, short, short);
extern void draw_tiles();

/* The names of the fighters chosen, and RANDOM MODE. */
void draw_select_names(void)
{
    unsigned short t[2][16] = {
        { 0xBE, 0xC0, 0xC3, 0xC4, 0xC6, 0xC8, 0xCA, 0xCC, 0xCE, 0xCE, 0xD0, 0xD2, 0xC1, 0xD4, 0xD6, 0xCE },
        { 0xBF, 0xC1, 0xC2, 0xC5, 0xC7, 0xC9, 0xCB, 0xCD, 0xCF, 0xCE, 0xD1, 0xD3, 0xC0, 0xD5, 0xD7, 0xCE },
    };

    if (entry_players & 1) {
        if (entry_cursors[0] == 0xD)
            erase_picture(0xBE, 2, 0x1C, 0);
        else
            draw_picture(t[entry_costumes[0]][fighter_at_cursor(entry_cursors[0])], 2, 0x1C, 0);
    }
    if (entry_players & 2) {
        if (entry_cursors[1] == 0xD)
            erase_picture(0xBE, 0x22, 0x1C, 0);
        else
            draw_picture(t[entry_costumes[1]][fighter_at_cursor(entry_cursors[1])], 0x22, 0x1C, 0);
    }
    if (random_chara != 0 && entry_timer > 0xF && survival_mode == 0)
        draw_tiles(tiles_random_mode, 0x26, 0x15, 8, 0);
}
