/* FUNC 0x5E59C 0xB0 */
extern unsigned char D_279651;
extern void load_tileset_colors(int, int);

/* Loads the colours of the ending, one tile set each time. */
void load_ending_colors_step(void)
{
    switch (D_279651) {
    case 0: load_tileset_colors(0x20, 2); break;
    case 1: load_tileset_colors(0x16, 3); break;
    case 2: load_tileset_colors(0x17, 0xa); break;
    case 3: load_tileset_colors(0x54, 0xf); break;
    case 4: load_tileset_colors(0x4c, 0x13); break;
    }
    D_279651++;
}
