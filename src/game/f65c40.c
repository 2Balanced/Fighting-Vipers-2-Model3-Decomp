/* FUNC 0x65C40 0x104 */
extern float arena_scale;
extern int arena_view_bits;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_scale_x(float), mtx_scale_z(float);
extern void pmg_draw_model(int);

/* The shadows of the walls and corners of the stage AC_CARRIER, as long as these stand: flat black
   models on the ground. */
void ac_carrier_draw_shadows(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (!(arena_view_bits & 0x8000000))
        pmg_draw_model(0x6A1);
    if (!(arena_view_bits & 0x4000000))
        pmg_draw_model(0x6A8);
    if (!(arena_view_bits & 0x2000000))
        pmg_draw_model(0x6A6);
    if (!(arena_view_bits & 0x1000000))
        pmg_draw_model(0x6A3);
    if (!(arena_view_bits & 0x8000)) {
        pmg_draw_model(0x8D2);
        pmg_draw_model(0x8D7);
    }
    if (!(arena_view_bits & 0x4000))
        pmg_draw_model(0x8D5);
    if (!(arena_view_bits & 0x2000)) {
        pmg_draw_model(0x8D4);
        pmg_draw_model(0x8D6);
    }
    if (!(arena_view_bits & 0x1000))
        pmg_draw_model(0x8D3);
    mtx_pop();
}
