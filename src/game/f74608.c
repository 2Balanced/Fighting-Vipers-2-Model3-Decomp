/* FUNC 0x74608 0xC0 */
extern void clear_text_layer(void);
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern char D_B4298[], D_B42AC[], D_B42E0[];
extern int D_580C34;

/* The head of the page BOUNDARY SCAN TEST. */
void draw_scan_errors_head(void)
{
    char buf[256];

    clear_text_layer();
    draw_text(D_B4298, D_30EDCC, 0x17, 3, 0, 0);
    sprintf(buf, D_B42AC, D_580C34);
    draw_text(buf, D_30EDCC, 0x18, 7, 0, 0);
    if (D_580C34 != 0)
        draw_text(D_B42E0, D_30EDCC, 8, 9, 0, 0);
}
