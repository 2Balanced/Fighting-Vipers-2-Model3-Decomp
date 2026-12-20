/* FUNC 0x3D840 0x4C */
extern void load_tileset_at(int, int);

void F_3D840(void)
{
    load_tileset_at(0x48, 0xa);
    load_tileset_at(0x4d, 0x15);
    load_tileset_at(0x56, 0x21);
    load_tileset_at(0xb, 0x22);
}
