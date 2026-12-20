/* FUNC 0x3D274 0x10 */
extern int D_274634;

/* Asks for the colours of the new screen, which are loaded in the gap between two frames. */
void request_tile_colors(void)
{
    D_274634 = 1;
}
