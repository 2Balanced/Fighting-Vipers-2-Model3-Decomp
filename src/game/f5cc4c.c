/* FUNC 0x5CC4C 0x80 */
/* DATA 0x27963F */
extern char D_277EA4[], D_2780A4[];
extern unsigned int mode_timer;
extern void load_tile_colors(char *, int);

unsigned char D_27963F = 0;

/* The map of the matches changes between two sets of colours, every fourth tick. The table is set
   up here each time: the compiler clears it, then stores the two addresses. */
void flicker_course_colors(void)
{
    char *tbl[2] = { D_277EA4, D_2780A4 };

    if ((mode_timer & 3) == 0)
        D_27963F++;
    load_tile_colors(tbl[D_27963F & 1], 0x1a);
}
