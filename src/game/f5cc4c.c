/* FUNC 0x5CC4C 0x80 */
/* DATA 0x27963F */
/* The initializer clears the array with a DImode zero, then stores both
   pointers. */
extern char D_277EA4[], D_2780A4[];
extern unsigned int D_58FD54;
extern void load_tile_colors(char *, int);

unsigned char D_27963F = 0;

/* Every fourth tick of D_58FD54 steps D_27963F, whose low bit picks which of
   two strings goes to load_tile_colors. */
void F_5CC4C(void)
{
    char *tbl[2] = { D_277EA4, D_2780A4 };

    if ((D_58FD54 & 3) == 0)
        D_27963F++;
    load_tile_colors(tbl[D_27963F & 1], 0x1a);
}
