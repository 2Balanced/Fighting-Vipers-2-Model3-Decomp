/* FUNC 0x5B28C 0x68 */
/* RODATA 0xB1070 */
extern void pmg_new_node(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_x(int);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* The logo, FIGHTING VIPERS and the 2, as models in front of the camera. Nothing calls it. */
void draw_logo_models(void)
{
    pmg_new_node();
    mtx_push();
    mtx_identity();
    mtx_translate(0.0f, 0.0f, -2.6f);
    mtx_turn_x(-0x1000);
    pmg_draw_model(0x1279);
    pmg_draw_model(0x1274);
    mtx_pop();
}
