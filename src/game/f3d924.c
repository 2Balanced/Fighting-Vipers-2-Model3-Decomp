/* FUNC 0x3D924 0xB8 */
extern void load_tileset_at(int, int);

/* Loads the tiles and colours of the film: the fighters' names and the background of the staff.
   Nothing calls it. */
void load_tiles_demo(void)
{
    load_tileset_at(0x21, 0xa);
    load_tileset_at(0x23, 0xb);
    load_tileset_at(0x26, 0xc);
    load_tileset_at(0x27, 0xd);
    load_tileset_at(0x29, 0xe);
    load_tileset_at(0x2b, 0xf);
    load_tileset_at(0x2d, 0x10);
    load_tileset_at(0x2f, 0x11);
    load_tileset_at(0x31, 0x12);
    load_tileset_at(0x33, 0x13);
    load_tileset_at(0x35, 0x14);
    load_tileset_at(0x37, 0x15);
    load_tileset_at(0x4c, 0x16);
}
