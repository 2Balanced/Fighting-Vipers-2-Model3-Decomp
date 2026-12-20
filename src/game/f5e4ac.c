/* FUNC 0x5E4AC 0x80 */
/* The initializer clears the array with a DImode zero, then stores both
   pointers. */
extern char D_277EA4[], D_2780A4[];
extern unsigned char D_27963F;
extern unsigned int D_58FD54;
extern void load_tile_colors(char *, int);

/* As F_5CC4C, with 2 for load_tile_colors's second argument. */
void F_5E4AC(void)
{
    char *tbl[2] = { D_277EA4, D_2780A4 };

    if ((D_58FD54 & 3) == 0)
        D_27963F++;
    load_tile_colors(tbl[D_27963F & 1], 2);
}
