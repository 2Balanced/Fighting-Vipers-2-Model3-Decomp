/* FUNC 0x5E4AC 0x80 */
/* The initializer clears the array with a DImode zero, then stores both
   pointers. */
extern char D_277EA4[], D_2780A4[];
extern unsigned char D_27963F;
extern unsigned int mode_timer;
extern void load_tile_colors(char *, int);

/* The same as flicker_course_colors for the ending, with another place for the colours. */
void flicker_ending_colors(void)
{
    char *tbl[2] = { D_277EA4, D_2780A4 };

    if ((mode_timer & 3) == 0)
        D_27963F++;
    load_tile_colors(tbl[D_27963F & 1], 2);
}
