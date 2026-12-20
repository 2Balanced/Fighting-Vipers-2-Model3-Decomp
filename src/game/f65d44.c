/* FUNC 0x65D44 0x12C */
extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);
extern float D_580D58;
extern int D_581738;
extern unsigned char D_2797A8;

/* The shadows of the walls and corners of the stage HANGAR, as long as these stand, and two pillars
   behind wall 0 when the camera sees it. */
void hangar_draw_shadows(void)
{
    mtx_push();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    if (D_2797A8 | (D_581738 & 0x80000000)) {
        pmg_draw_model(0x8c8);
        pmg_draw_model(0x8c9);
    }
    if (!(D_581738 & 0x8000000))
        pmg_draw_model(0x70e);
    if (!(D_581738 & 0x4000000))
        pmg_draw_model(0x70b);
    if (!(D_581738 & 0x2000000))
        pmg_draw_model(0x70f);
    if (!(D_581738 & 0x1000000))
        pmg_draw_model(0x711);
    if (!(D_581738 & 0x8000)) {
        pmg_draw_model(0x796);
        pmg_draw_model(0x78f);
    }
    if (!(D_581738 & 0x4000))
        pmg_draw_model(0x788);
    if (!(D_581738 & 0x2000)) {
        pmg_draw_model(0x7a5);
        pmg_draw_model(0x784);
    }
    if (!(D_581738 & 0x1000))
        pmg_draw_model(0x7ae);
    mtx_pop();
}
