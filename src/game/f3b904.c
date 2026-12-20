/* FUNC 0x3B904 0x1C */
extern int D_274658, D_27465C;

/* Sets both words for the brightness of the layers to 0x808080. Nothing calls it. */
void tilemap_set_black(void)
{
    int mask = 0x808080;

    D_274658 = mask;
    D_27465C = mask;
}
