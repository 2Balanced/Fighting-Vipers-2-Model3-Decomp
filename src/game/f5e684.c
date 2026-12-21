/* FUNC 0x5E684 0x10C */
extern char super_ko_upper_glow[];
extern char super_ko_lower_glow[];
extern void copy_tile_colors(int *, int, int, int);
extern short super_ko_glow_step;
extern unsigned char country;

/* The body figure on the page about the super K.O. glows. */
void glow_super_ko_page_colors(void)
{
    int *tbl[12];
    int *tbl2[12];

    memcpy(tbl, super_ko_upper_glow, 0x30);
    memcpy(tbl2, super_ko_lower_glow, 0x30);
    copy_tile_colors(tbl[super_ko_glow_step], 0x23, 0, 0x14);
    copy_tile_colors(tbl2[super_ko_glow_step], 0x23, 1, 0x14);
    if (country) {
        copy_tile_colors(tbl[super_ko_glow_step], 0x24, 0, 0x14);
        copy_tile_colors(tbl2[super_ko_glow_step], 0x24, 1, 0x14);
    }
    if (++super_ko_glow_step > 11)
        super_ko_glow_step = 0;
}
