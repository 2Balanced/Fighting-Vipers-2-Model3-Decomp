/* FUNC 0x3B904 0x1C */
extern int layer_brightness_0, layer_brightness_1;

/* Sets both words for the brightness of the layers to 0x808080. Nothing calls it. */
void tilemap_set_black(void)
{
    int mask = 0x808080;

    layer_brightness_0 = mask;
    layer_brightness_1 = mask;
}
