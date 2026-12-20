/* FUNC 0x5B350 0x38 */
extern void draw_tiles(void *, int, int, int, int);
extern char D_26BBC4[];

/* The SEGA logo at the start of the attract mode. */
void draw_sega_logo(void)
{
    draw_tiles(D_26BBC4, 3, 0, 0, 2);
}
