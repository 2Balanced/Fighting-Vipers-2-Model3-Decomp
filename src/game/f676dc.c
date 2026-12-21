/* FUNC 0x676DC 0x158 */
/* RODATA 0xB2070 */
extern int vblank_count, arena_view_bits;
extern float arena_scale;
extern int corner_seen_bits[];
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_scale_x(float), mtx_scale_z(float);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(short), mtx_turn_x(short);
extern void pmg_draw_model(int);

/* The lights at the corners of the stage BUILDING, which swing. */
void building_draw_searchlights(void)
{
    float m[24];
    unsigned char i;
    int c;
    int a = -0x6000;
    short t = (vblank_count & 0x3FF) - 0x200;

    t = abs(t);
    mtx_push();
    mtx_identity();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    for (i = 0; i < 4; i++) {
        mtx_push();
        if (arena_view_bits & corner_seen_bits[i]) {
            int b = 0x4000 - t * 16;

            mtx_push();
            mtx_translate(-7.0f, 8.2f, -7.0f);
            mtx_turn_y(a);
            mtx_turn_x(b);
            pmg_draw_model(0x14AE);
            mtx_pop();
        }
        c = 0x4000 + t * 16;
        mtx_translate(-8.4f, -0.8f, -8.4f);
        mtx_turn_y(a);
        mtx_turn_x(c);
        pmg_draw_model(0x14AE);
        mtx_pop();
        mtx_turn_y(0x4000);
    }
    mtx_pop();
}
