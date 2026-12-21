/* FUNC 0x65164 0x258 */
/* RODATA 0xB1D0C */
extern unsigned char all_walls_shown;
extern int arena_view_bits;
extern float arena_scale;
extern const int wall_inside_bits[], wall_broken_bits[], wall_outside_bits[];
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_scale_x(float), mtx_scale_z(float), mtx_turn_y(short);
extern void mtx_translate(float, float, float);
extern void wall_chains_swing(unsigned char i);
extern void pmg_draw_model(int);

/* The chains on the walls of the stage ROOM_00, three in a row and each in three pieces, as long as
   the wall stands and is in view. They swing after a fighter has hit the wall. */
void room_00_draw_chains(void)
{
    float pts[9][3] = {
        { -4.0f, 2.7f, -6.0f }, { -4.0f, 1.7f, -6.0f }, { -4.0f, 0.7f, -6.0f },
        { 0.0f, 2.7f, -6.0f }, { 0.0f, 1.7f, -6.0f }, { 0.0f, 0.7f, -6.0f },
        { 4.0f, 2.7f, -6.0f }, { 4.0f, 1.7f, -6.0f }, { 4.0f, 0.7f, -6.0f },
    };
    short ang[4] = { 0, 0x4000, 0x8000, 0xC000 };
    unsigned char i, j;

    mtx_push();
    if (all_walls_shown == 0) {
        for (i = 0; i < 4; i++) {
            if ((arena_view_bits & wall_inside_bits[i]) && !(arena_view_bits & wall_broken_bits[i])) {
                for (j = 0; j < 9; j++) {
                    mtx_identity();
                    mtx_scale_x(arena_scale);
                    mtx_scale_z(arena_scale);
                    mtx_turn_y(ang[i]);
                    mtx_translate(pts[j][0], pts[j][1], pts[j][2]);
                    wall_chains_swing(i);
                    pmg_draw_model(0x643);
                }
            }
        }
    } else {
        for (i = 0; i < 4; i++) {
            if (!(arena_view_bits & wall_broken_bits[i])) {
                for (j = 0; j < 9; j++) {
                    mtx_identity();
                    mtx_scale_x(arena_scale);
                    mtx_scale_z(arena_scale);
                    mtx_turn_y(ang[i]);
                    if (arena_view_bits & wall_outside_bits[i]) {
                        mtx_translate(0, 0, -12.0f);
                        mtx_turn_y(0x8000);
                    }
                    mtx_translate(pts[j][0], pts[j][1], pts[j][2]);
                    wall_chains_swing(i);
                    pmg_draw_model(0x643);
                }
            }
        }
    }
    mtx_pop();
}
