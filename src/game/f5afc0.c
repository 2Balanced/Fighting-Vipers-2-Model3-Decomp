/* FUNC 0x5AFC0 0x30 */
extern void draw_picture(int, int, int, int);

/* As draw_round_mask, on layer 2. Nothing calls it. */
void draw_round_mask_layer_2(void)
{
    draw_picture(0x5E, 0, 0, 2);
}
