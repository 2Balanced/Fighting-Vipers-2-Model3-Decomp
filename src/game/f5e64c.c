/* FUNC 0x5E64C 0x38 */
extern char D_19F0E0[];
extern void draw_tiles(char *, int, int, int, int);

/* The logo of the title on the text layer. */
void draw_logo(void)
{
    draw_tiles(D_19F0E0, 0x26, 0, 0, 0);
}
