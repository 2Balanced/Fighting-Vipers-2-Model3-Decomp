/* FUNC 0x3D4A0 0x34 */
extern void load_tileset_colors(int, int);

/* Loads the colours of the test mode. Nothing calls it. */
void load_test_mode_colors(void)
{
    load_tileset_colors(13, 1);
    load_tileset_colors(0x4B, 2);
}
