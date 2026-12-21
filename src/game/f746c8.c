/* FUNC 0x746C8 0x68 */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];
extern char D_B42BC[];
extern char *test_list_pos;

/* One line of the page BOUNDARY SCAN TEST: an error. */
void draw_scan_error(int a, int b, int c)
{
    char buf[256];

    sprintf(buf, D_B42BC, a, b, c);
    draw_text(buf, text_layer, 0xe, test_list_pos + 0xb, 0, 0);
}
