/* FUNC 0x3B6E4 0x64 */
extern short layer_0_y, layer_0_x, layer_1_y, layer_1_x;
extern short layer_2_y, layer_2_x, layer_3_y, layer_3_x;
extern void tilemap_pack_scroll(void);

/* Sets the scroll of all four layers to 0. */
void tilemap_reset_scroll(void)
{
    short zero = 0;

    layer_0_y = zero;
    layer_0_x = zero;
    layer_1_y = zero;
    layer_1_x = zero;
    layer_2_y = zero;
    layer_2_x = zero;
    layer_3_y = zero;
    layer_3_x = zero;
    tilemap_pack_scroll();
}
