/* FUNC 0x3D8D8 0x4C */
extern void load_tileset_colors(int, int);

/* Loads the colours for entering a name. */
void load_name_colors(void)
{
    load_tileset_colors(0x48, 0xA);
    load_tileset_colors(0x4D, 0x15);
    load_tileset_colors(0x56, 0x21);
    load_tileset_colors(0xB, 0x22);
}
