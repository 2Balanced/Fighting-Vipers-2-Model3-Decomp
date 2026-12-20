/* FUNC 0x3D7D4 0x28 */
extern int load_tileset_colors(int, int);

/* Loads the colours for continuing. */
int load_continue_colors(void)
{
    return load_tileset_colors(0x55, 0x2C);
}
