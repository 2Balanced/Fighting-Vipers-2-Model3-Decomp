/* FUNC 0x5CC4C 0x80 */
/* DATA 0x27963F */
extern char flicker_colors_0[], flicker_colors_1[];
extern unsigned int mode_timer;
extern void load_tile_colors(char *, int);

unsigned char flicker_colors_step = 0;

/* The map of the matches changes between two sets of colours, every fourth tick. The table is set
   up here each time: the compiler clears it, then stores the two addresses. */
void flicker_course_colors(void)
{
    char *tbl[2] = { flicker_colors_0, flicker_colors_1 };

    if ((mode_timer & 3) == 0)
        flicker_colors_step++;
    load_tile_colors(tbl[flicker_colors_step & 1], 0x1a);
}
