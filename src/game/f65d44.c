/* FUNC 0x65D44 0x12C */
extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);
extern float arena_scale;
extern int arena_view_bits;
extern unsigned char all_walls_shown;

/* The shadows of the walls and corners of the stage HANGAR, as long as these stand, and two pillars
   behind wall 0 when the camera sees it. */
void hangar_draw_shadows(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (all_walls_shown | (arena_view_bits & 0x80000000)) {
        pmg_draw_model(0x8c8);
        pmg_draw_model(0x8c9);
    }
    if (!(arena_view_bits & 0x8000000))
        pmg_draw_model(0x70e);
    if (!(arena_view_bits & 0x4000000))
        pmg_draw_model(0x70b);
    if (!(arena_view_bits & 0x2000000))
        pmg_draw_model(0x70f);
    if (!(arena_view_bits & 0x1000000))
        pmg_draw_model(0x711);
    if (!(arena_view_bits & 0x8000)) {
        pmg_draw_model(0x796);
        pmg_draw_model(0x78f);
    }
    if (!(arena_view_bits & 0x4000))
        pmg_draw_model(0x788);
    if (!(arena_view_bits & 0x2000)) {
        pmg_draw_model(0x7a5);
        pmg_draw_model(0x784);
    }
    if (!(arena_view_bits & 0x1000))
        pmg_draw_model(0x7ae);
    mtx_pop();
}
