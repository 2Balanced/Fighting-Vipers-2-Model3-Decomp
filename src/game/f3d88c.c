/* FUNC 0x3D88C 0x4C */
extern void load_tileset_tiles(int, int);

/* Loads the tiles for entering a name. */
void load_name_tiles(void)
{
    load_tileset_tiles(0x48, 0xA);
    load_tileset_tiles(0x4D, 0x15);
    load_tileset_tiles(0x56, 0x21);
    load_tileset_tiles(0xB, 0x22);
}
