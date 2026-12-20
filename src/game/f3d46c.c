/* FUNC 0x3D46C 0x34 */
extern void load_tileset_tiles(int, int);

/* Loads the tiles of the test mode. Nothing calls it. */
void load_test_mode_tiles(void)
{
    load_tileset_tiles(13, 1);
    load_tileset_tiles(0x4B, 2);
}
