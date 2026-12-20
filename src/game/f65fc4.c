/* FUNC 0x65FC4 0xA4 */
extern float D_580D58;
extern int D_581738;
extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* The pillars at the corners of the stage STORE, when the camera sees them. */
void store_draw_corners(void)
{
    mtx_push();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    if (D_581738 & 0x80000)
        pmg_draw_model(0x769);
    if (D_581738 & 0x40000)
        pmg_draw_model(0x768);
    if (D_581738 & 0x20000)
        pmg_draw_model(0x767);
    if (D_581738 & 0x10000)
        pmg_draw_model(0x76a);
    mtx_pop();
}
