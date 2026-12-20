/* FUNC 0x746C8 0x68 */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern char D_B42BC[];
extern char *D_580E98;

/* One line of the page BOUNDARY SCAN TEST: an error. */
void draw_scan_error(int a, int b, int c)
{
    char buf[256];

    sprintf(buf, D_B42BC, a, b, c);
    draw_text(buf, D_30EDCC, 0xe, D_580E98 + 0xb, 0, 0);
}
