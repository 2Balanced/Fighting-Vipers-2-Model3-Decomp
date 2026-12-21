/* FUNC 0x59760 0x210 */
/* RODATA 0xB0EC8 */
/* DATA 0x279648 */
extern int sub_mode_mask;
extern unsigned int win_streak;
extern unsigned char who_plays, champion;
extern unsigned short tiles_body_left_0[], tiles_body_left_1[], tiles_body_left_2[], tiles_body_left_3[],
    tiles_body_left_4[], tiles_body_left_5[], tiles_body_left_6[], tiles_body_left_7[], tiles_body_left_8[],
    tiles_body_left_9[], tiles_body_left_10[];
extern unsigned short tiles_body_right_0[], tiles_body_right_1[], tiles_body_right_2[], tiles_body_right_3[],
    tiles_body_right_4[], tiles_body_right_5[], tiles_body_right_6[], tiles_body_right_7[],
    tiles_body_right_8[], tiles_body_right_9[], tiles_body_right_10[];
extern void draw_tiles(unsigned short *s, short color, short x, short y, short f);

int body_figure_streak = 0;

/* The green figures in the upper corners, which show the state of the armour. The champion's takes
   another pose with every third win in a row up to 24, and at 69 and 77. */
void draw_body_figures(void)
{
    unsigned short n[2] = { 0, 0 };
    unsigned short *left[11] = {
        tiles_body_left_0, tiles_body_left_1, tiles_body_left_2, tiles_body_left_3, tiles_body_left_4,
        tiles_body_left_5, tiles_body_left_6, tiles_body_left_7, tiles_body_left_8, tiles_body_left_9,
        tiles_body_left_10
    };
    unsigned short *right[11] = {
        tiles_body_right_0, tiles_body_right_1, tiles_body_right_2, tiles_body_right_3, tiles_body_right_4,
        tiles_body_right_5, tiles_body_right_6, tiles_body_right_7, tiles_body_right_8, tiles_body_right_9,
        tiles_body_right_10
    };

    if ((sub_mode_mask & 0x200000) || win_streak <= 1)
        body_figure_streak = win_streak;
    switch (who_plays) {
    case 1:
        break;
    case 2:
        break;
    case 3:
        if (champion != 0) {
            unsigned char k = champion - 1;

            if (body_figure_streak == 0x4D)
                n[k] = 10;
            else if (body_figure_streak == 0x45)
                n[k] = 9;
            else if (body_figure_streak > 0x17)
                n[k] = 8;
            else if (body_figure_streak > 0x14)
                n[k] = 7;
            else if (body_figure_streak > 0x11)
                n[k] = 6;
            else if (body_figure_streak > 0xE)
                n[k] = 5;
            else if (body_figure_streak > 0xB)
                n[k] = 4;
            else if (body_figure_streak > 8)
                n[k] = 3;
            else if (body_figure_streak > 5)
                n[k] = 2;
            else if (body_figure_streak > 2)
                n[k] = 1;
        }
        break;
    case 4:
        break;
    }
    draw_tiles(left[n[0]], 1, 0, 1, 0);
    draw_tiles(right[n[1]], 3, 0x39, 1, 0);
}
