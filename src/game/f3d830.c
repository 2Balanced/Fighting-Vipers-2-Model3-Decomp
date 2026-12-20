/* FUNC 0x3D830 0x10 */
extern int D_274640;

/* Has layer 2 sent in the gap between two frames. Nothing calls it. */
void request_layer_2(void)
{
    D_274640 = 1;
}
