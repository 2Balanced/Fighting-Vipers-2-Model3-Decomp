/* FUNC 0x3B8D0 0x1C */
extern int layer_brightness_0, layer_brightness_1;

/* Sets both words for the brightness of the layers to 0x7F7F7F. Nothing calls it. */
void tilemap_set_white(void)
{
    layer_brightness_0 = 0x7F7F7F;
    layer_brightness_1 = 0x7F7F7F;
}
