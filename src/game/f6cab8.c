/* FUNC 0x6CAB8 0xF4 */
/* RODATA 0xB2730 */
extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* Shows the corners of the squares around the ring, 7 x 7 of them, s / n apart, each with the three
   axes (model 0x12D4). Nothing calls it. */
void ground_draw_grid(int n, float s)
{
    float x, z, d;
    int i, j;

    d = s / n;
    z = -s / 2;
    for (i = 0; i <= 6; i++) {
        x = -s / 2;
        for (j = 0; j <= 6; j++) {
            mtx_push();
            mtx_translate(x, 0.0f, z);
            pmg_draw_model(0x12D4);
            mtx_pop();
            x += d;
        }
        z += d;
    }
}
