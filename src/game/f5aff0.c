/* FUNC 0x5AFF0 0x6C */
extern char tiles_logo[];
extern unsigned char chute_type;
extern void draw_tiles(char *, int, int, int, int);
extern void draw_picture(int, int, int, int);

/* The title: the logo and the copyright. */
void draw_title(void)
{
    draw_tiles(tiles_logo, 0x26, 0, 0, 2);
    if (chute_type == 0)
        draw_picture(0x9e, 0x33, 0x29, 0);
    else
        draw_picture(0x9e, 0x33, 0x24, 0);
}
