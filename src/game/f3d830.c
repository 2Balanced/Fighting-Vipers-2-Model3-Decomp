/* FUNC 0x3D830 0x10 */
extern int layer_2_requested;

/* Has layer 2 sent in the gap between two frames. Nothing calls it. */
void request_layer_2(void)
{
    layer_2_requested = 1;
}
