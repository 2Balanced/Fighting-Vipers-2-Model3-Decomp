/* FUNC 0x6DC74 0x78 */
/* RODATA 0xB2D88 */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];

/* Writes a text at (a, b) for the memory tests. The text arrives in r5 and goes to sprintf untouched. */
void test_print(unsigned char a, unsigned char b)
{
    char buf[256];

    sprintf(buf, "%s");
    draw_text(buf, text_layer, a, b, 0, 0);
}
