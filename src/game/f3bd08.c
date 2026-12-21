/* FUNC 0x3BD08 0xB0 */
extern unsigned short text_layer[];

/* Puts a block of tiles on the text layer, without the columns beyond the edges of the screen. */
void draw_tiles_clipped(unsigned short *p, short pal, short x, short y)
{
    int w, h, i, j, c, row;
    unsigned int col;

    w = *p++;
    h = *p++;
    c = pal << 8;
    row = y;
    for (j = 0; j < h; j++, row++) {
        col = x;
        for (i = 0; i < w; i++, col++) {
            if (col <= 0x3E)
                text_layer[row * 64 + col] = *p++ + c;
            else
                p++;
        }
    }
}
