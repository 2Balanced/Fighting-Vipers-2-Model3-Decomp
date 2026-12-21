/* FUNC 0x5B350 0x38 */
extern void draw_tiles(void *, int, int, int, int);
extern char tiles_sega[];

/* The SEGA logo at the start of the attract mode. */
void draw_sega_logo(void)
{
    draw_tiles(tiles_sega, 3, 0, 0, 2);
}
