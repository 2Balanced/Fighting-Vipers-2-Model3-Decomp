/* FUNC 0x64ED8 0x28C */
/* RODATA 0xB1D00 */
extern const short arena_walls[][4];
extern const unsigned char turned_walls_stages[];
extern const int wall_inside_bits[], wall_broken_bits[], wall_outside_bits[];
extern unsigned char stage_no, all_walls_shown;
extern int arena_view_bits;
extern float arena_scale;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_scale_x(float), mtx_scale_z(float), mtx_turn_y(short);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int);

/* Draws the walls that still stand. */
void arena_draw_walls(void)
{
    short ang[3] = { 0x4000, 0x8000, 0xC000 };
    unsigned int i;

    if (arena_walls[stage_no][0] < 0)
        return;
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (all_walls_shown == 0) {
        for (i = 0; i < 4; i++) {
            if ((arena_view_bits & wall_inside_bits[i]) && !(arena_view_bits & wall_broken_bits[i]))
                pmg_draw_model(arena_walls[stage_no][i]);
            mtx_turn_y(0x4000);
        }
    } else if (turned_walls_stages[stage_no] == 0) {
        for (i = 0; i < 4; i++) {
            if (!(arena_view_bits & wall_broken_bits[i]))
                pmg_draw_model(arena_walls[stage_no][i]);
            mtx_turn_y(0x4000);
        }
    } else {
        for (i = 0; i < 4; i++) {
            if (!(arena_view_bits & wall_broken_bits[i])) {
                if (arena_view_bits & wall_outside_bits[i]) {
                    mtx_translate(0, 0, -6.0f);
                    mtx_turn_y(0x8000);
                    mtx_translate(0, 0, 6.0f);
                    pmg_draw_model(arena_walls[stage_no][i]);
                } else {
                    pmg_draw_model(arena_walls[stage_no][i]);
                }
            }
            mtx_identity();
            mtx_scale_x(arena_scale);
            mtx_scale_z(arena_scale);
            mtx_turn_y(ang[i]);
        }
    }
    mtx_pop();
}
