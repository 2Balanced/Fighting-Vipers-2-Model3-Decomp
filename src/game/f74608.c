/* FUNC 0x74608 0xC0 */
extern void clear_text_layer(void);
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];
extern char bundary_scan_test_text[], total_errors_text[], pattern_number_bit_p_text[];
extern int scan_error_count;

/* The head of the page BOUNDARY SCAN TEST. */
void draw_scan_errors_head(void)
{
    char buf[256];

    clear_text_layer();
    draw_text(bundary_scan_test_text, text_layer, 0x17, 3, 0, 0);
    sprintf(buf, total_errors_text, scan_error_count);
    draw_text(buf, text_layer, 0x18, 7, 0, 0);
    if (scan_error_count != 0)
        draw_text(pattern_number_bit_p_text, text_layer, 8, 9, 0, 0);
}
