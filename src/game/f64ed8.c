/* FUNC 0x64ED8 0x28C */
/* RODATA 0xB1D00 */
extern const short D_B1ADA[][4];
extern const unsigned char D_B1CA8[];
extern const int D_B1C20[], D_B1C5C[], D_B1C84[];
extern unsigned char D_58FD9F, D_2797A8;
extern int D_581738;
extern float D_580D58;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_scale_x(float), mtx_scale_z(float), mtx_turn_y(short);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int);

/* Draws the walls that still stand. */
void arena_draw_walls(void)
{
    short ang[3] = { 0x4000, 0x8000, 0xC000 };
    unsigned int i;

    if (D_B1ADA[D_58FD9F][0] < 0)
        return;
    mtx_push();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    if (D_2797A8 == 0) {
        for (i = 0; i < 4; i++) {
            if ((D_581738 & D_B1C20[i]) && !(D_581738 & D_B1C5C[i]))
                pmg_draw_model(D_B1ADA[D_58FD9F][i]);
            mtx_turn_y(0x4000);
        }
    } else if (D_B1CA8[D_58FD9F] == 0) {
        for (i = 0; i < 4; i++) {
            if (!(D_581738 & D_B1C5C[i]))
                pmg_draw_model(D_B1ADA[D_58FD9F][i]);
            mtx_turn_y(0x4000);
        }
    } else {
        for (i = 0; i < 4; i++) {
            if (!(D_581738 & D_B1C5C[i])) {
                if (D_581738 & D_B1C84[i]) {
                    mtx_translate(0, 0, -6.0f);
                    mtx_turn_y(0x8000);
                    mtx_translate(0, 0, 6.0f);
                    pmg_draw_model(D_B1ADA[D_58FD9F][i]);
                } else {
                    pmg_draw_model(D_B1ADA[D_58FD9F][i]);
                }
            }
            mtx_identity();
            mtx_scale_x(D_580D58);
            mtx_scale_z(D_580D58);
            mtx_turn_y(ang[i]);
        }
    }
    mtx_pop();
}
