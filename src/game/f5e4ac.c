/* FUNC 0x5E4AC 0x80 */
/* The initializer clears the array with a DImode zero, then stores both
   pointers. */
extern char flicker_colors_0[], flicker_colors_1[];
extern unsigned char flicker_colors_step;
extern unsigned int mode_timer;
extern void load_tile_colors(char *, int);

/* The same as flicker_course_colors for the ending, with another place for the colours. */
void flicker_ending_colors(void)
{
    char *tbl[2] = { flicker_colors_0, flicker_colors_1 };

    if ((mode_timer & 3) == 0)
        flicker_colors_step++;
    load_tile_colors(tbl[flicker_colors_step & 1], 2);
}
