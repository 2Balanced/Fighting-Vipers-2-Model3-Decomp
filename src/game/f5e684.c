/* FUNC 0x5E684 0x10C */
extern char D_B1148[];
extern char D_B1178[];
extern void copy_tile_colors(int *, int, int, int);
extern short D_279630;
extern unsigned char D_120557;

/* The body figure on the page about the super K.O. glows. */
void glow_super_ko_page_colors(void)
{
    int *tbl[12];
    int *tbl2[12];

    memcpy(tbl, D_B1148, 0x30);
    memcpy(tbl2, D_B1178, 0x30);
    copy_tile_colors(tbl[D_279630], 0x23, 0, 0x14);
    copy_tile_colors(tbl2[D_279630], 0x23, 1, 0x14);
    if (D_120557) {
        copy_tile_colors(tbl[D_279630], 0x24, 0, 0x14);
        copy_tile_colors(tbl2[D_279630], 0x24, 1, 0x14);
    }
    if (++D_279630 > 11)
        D_279630 = 0;
}
