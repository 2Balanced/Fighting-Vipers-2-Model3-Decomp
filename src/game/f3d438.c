/* FUNC 0x3D438 0x34 */
extern int load_tileset_at(int, int);

/* Loads the tile sets of the test mode, tiles and colours. */
void load_tiles_test_mode(void)
{
    load_tileset_at(0xD, 1);
    load_tileset_at(0x4B, 2);
}
