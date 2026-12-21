/* FUNC 0x3D274 0x10 */
extern int tile_colors_requested;

/* Asks for the colours of the new screen, which are loaded in the gap between two frames. */
void request_tile_colors(void)
{
    tile_colors_requested = 1;
}
