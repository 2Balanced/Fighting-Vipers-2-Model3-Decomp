/* FUNC 0x3D784 0x28 */
extern int load_tileset_at(int, int);

/* Loads the tile set for continuing, tiles and colours. Nothing calls it. */
int load_tiles_continue(void)
{
    return load_tileset_at(0x55, 0x2C);
}
