/* FUNC 0x3B8D0 0x1C */
extern int D_274658, D_27465C;

/* Sets both words for the brightness of the layers to 0x7F7F7F. Nothing calls it. */
void tilemap_set_white(void)
{
    D_274658 = 0x7F7F7F;
    D_27465C = 0x7F7F7F;
}
