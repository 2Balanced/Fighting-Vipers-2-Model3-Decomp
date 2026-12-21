/* FUNC 0x3B748 0x114 */
/* DATA 0x274680 */
extern short layer_0_y, layer_1_y, layer_2_y, layer_3_y;
extern unsigned short layer_0_x, layer_1_x, layer_2_x, layer_3_x;
extern int layer_0_place, layer_1_place, layer_2_place, layer_3_place;

unsigned char layer_0_on = 1;
unsigned char layer_1_on = 1;
unsigned char layer_2_on = 1;
unsigned char layer_3_on = 1;
unsigned char layer_0_line_scroll = 0;
unsigned char layer_1_line_scroll = 0;
unsigned char layer_2_line_scroll = 0;
unsigned char layer_3_line_scroll = 0;

/* Packs the scroll and the switches of the four layers into the words for their registers. */
void tilemap_pack_scroll(void)
{
    layer_0_place = (layer_0_y << 16) | (layer_0_x & 0x1FF) | (layer_0_on << 31) | (layer_0_line_scroll << 15);
    layer_1_place = (layer_1_y << 16) | (layer_1_x & 0x1FF) | (layer_1_on << 31) | (layer_1_line_scroll << 15);
    layer_2_place = (layer_2_y << 16) | (layer_2_x & 0x1FF) | (layer_2_on << 31) | (layer_2_line_scroll << 15);
    layer_3_place = (layer_3_y << 16) | (layer_3_x & 0x1FF) | (layer_3_on << 31) | (layer_3_line_scroll << 15);
}
