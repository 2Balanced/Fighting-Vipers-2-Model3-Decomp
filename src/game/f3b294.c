/* FUNC 0x3B294 0x74 */
extern void tilemap_reset_scroll(void);
extern void layer_reset_line_scroll(int);
extern void tilemap_load_tiles(void);
extern void clear_screen(void);
extern void tilemap_fill_masks(void);
extern void tilemap_set_normal(void);
extern void tilemap_send(void);
extern int tile_reg_08, layer_priority, TILE_REGS[];

/* Sets up the two-dimensional layers and clears them. */
void tilemap_init(void)
{
    tile_reg_08 = 0xEF;
    TILE_REGS[2] = 0xEF;
    layer_priority = 0x300;
    tilemap_reset_scroll();
    layer_reset_line_scroll(0);
    layer_reset_line_scroll(1);
    layer_reset_line_scroll(2);
    layer_reset_line_scroll(3);
    tilemap_load_tiles();
    clear_screen();
    tilemap_fill_masks();
    tilemap_set_normal();
    tilemap_send();
}
