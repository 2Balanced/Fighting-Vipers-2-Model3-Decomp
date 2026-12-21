/* FUNC 0x65E70 0x154 */
extern float arena_scale;
extern unsigned char all_walls_shown;
extern int arena_view_bits;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_scale_x(float), mtx_scale_z(float);
extern void pmg_draw_model(int), mtx_turn_y(int);

/* The shadows of the walls of the stage ROOM_00 on the ground beside the ring, as long as these
   stand. */
void room_00_draw_shadows(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (all_walls_shown != 0) {
        if (!(arena_view_bits & 0x8000000))
            pmg_draw_model(0x6B4);
        mtx_turn_y(0x4000);
        if (!(arena_view_bits & 0x4000000))
            pmg_draw_model(0x6B4);
        mtx_turn_y(0x4000);
        if (!(arena_view_bits & 0x2000000))
            pmg_draw_model(0x6B4);
        mtx_turn_y(0x4000);
        if (!(arena_view_bits & 0x1000000))
            pmg_draw_model(0x6B4);
    } else {
        if ((arena_view_bits & 0x88000000) == 0x80000000)
            pmg_draw_model(0x6B4);
        mtx_turn_y(0x4000);
        if ((arena_view_bits & 0x44000000) == 0x40000000)
            pmg_draw_model(0x6B4);
        mtx_turn_y(0x4000);
        if ((arena_view_bits & 0x22000000) == 0x20000000)
            pmg_draw_model(0x6B4);
        mtx_turn_y(0x4000);
        if ((arena_view_bits & 0x11000000) == 0x10000000)
            pmg_draw_model(0x6B4);
    }
    mtx_pop();
}
