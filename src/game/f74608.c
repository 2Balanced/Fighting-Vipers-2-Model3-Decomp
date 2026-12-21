/* FUNC 0x74608 0xC0 */
extern void clear_text_layer(void);
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];
extern char D_B4298[], D_B42AC[], D_B42E0[];
extern int scan_error_count;

/* The head of the page BOUNDARY SCAN TEST. */
void draw_scan_errors_head(void)
{
    char buf[256];

    clear_text_layer();
    draw_text(D_B4298, text_layer, 0x17, 3, 0, 0);
    sprintf(buf, D_B42AC, scan_error_count);
    draw_text(buf, text_layer, 0x18, 7, 0, 0);
    if (scan_error_count != 0)
        draw_text(D_B42E0, text_layer, 8, 9, 0, 0);
}
