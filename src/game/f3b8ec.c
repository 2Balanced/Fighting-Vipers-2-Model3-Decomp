/* FUNC 0x3B8EC 0x18 */
extern int layer_brightness_0, layer_brightness_1;

/* Sets both words for the brightness of the layers to 0, the colours as they are. */
void tilemap_set_normal(void)
{
    layer_brightness_0 = 0;
    layer_brightness_1 = 0;
}
