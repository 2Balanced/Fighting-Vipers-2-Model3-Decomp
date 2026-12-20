/* FUNC 0x65C40 0x104 */
extern float D_580D58;
extern int D_581738;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_scale_x(float), mtx_scale_z(float);
extern void pmg_draw_model(int);

/* The shadows of the walls and corners of the stage AC_CARRIER, as long as these stand: flat black
   models on the ground. */
void ac_carrier_draw_shadows(void)
{
    mtx_push();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    if (!(D_581738 & 0x8000000))
        pmg_draw_model(0x6A1);
    if (!(D_581738 & 0x4000000))
        pmg_draw_model(0x6A8);
    if (!(D_581738 & 0x2000000))
        pmg_draw_model(0x6A6);
    if (!(D_581738 & 0x1000000))
        pmg_draw_model(0x6A3);
    if (!(D_581738 & 0x8000)) {
        pmg_draw_model(0x8D2);
        pmg_draw_model(0x8D7);
    }
    if (!(D_581738 & 0x4000))
        pmg_draw_model(0x8D5);
    if (!(D_581738 & 0x2000)) {
        pmg_draw_model(0x8D4);
        pmg_draw_model(0x8D6);
    }
    if (!(D_581738 & 0x1000))
        pmg_draw_model(0x8D3);
    mtx_pop();
}
