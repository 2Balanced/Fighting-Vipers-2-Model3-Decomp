/* FUNC 0x5B28C 0x68 */
/* RODATA 0xB1070 */
extern void F_67834(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_x(int);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

void F_5B28C(void)
{
    F_67834();
    mtx_push();
    mtx_identity();
    mtx_translate(0.0f, 0.0f, -2.6f);
    mtx_turn_x(-0x1000);
    pmg_draw_model(0x1279);
    pmg_draw_model(0x1274);
    mtx_pop();
}
