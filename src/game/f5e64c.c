/* FUNC 0x5E64C 0x38 */
extern char tiles_logo[];
extern void draw_tiles(char *, int, int, int, int);

/* The logo of the title on the text layer. */
void draw_logo(void)
{
    draw_tiles(tiles_logo, 0x26, 0, 0, 0);
}
