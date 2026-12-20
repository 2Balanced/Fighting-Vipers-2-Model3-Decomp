/* FUNC 0x6DCEC 0x88 */
/* RODATA 0xB2D8C */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];

/* Writes the checksum a and the text b at (c + 8, d). */
void test_print_sum(unsigned short a, char *b, unsigned char c, unsigned char d)
{
    char buf[256];

    sprintf(buf, " %04x%s", a, b);
    draw_text(buf, D_30EDCC, c + 8, d, 0, 0);
}
