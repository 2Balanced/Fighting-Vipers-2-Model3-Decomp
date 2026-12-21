/* FUNC 0x69DB8 0x210 */
/* RODATA 0xB24D8 */
#include "letter.h"

extern signed char name_letter_no;
extern signed char name_letters[];
extern unsigned short name_cube_xang[], name_cube_yang[];
extern const TurningLetter letter_models[];
extern int mode_timer;
extern void pmg_push_state(void), pmg_pop_state(void), mtx_push(void), mtx_pop(void), mtx_identity(void),
    pmg_new_node(void);
extern void light_set_direction(float, float, float);
extern void light_set_direct(float);
extern void light_set_ambient(float, float);
extern void view_set_priority(int);
extern void mtx_translate(float, float, float);
extern void mtx_turn_x(int), mtx_turn_y(int), pmg_draw_model(int);
extern void draw_digit_3x2(short, short, short, short);
extern void draw_picture(int, int, int, int);

/* The older name entry: draws the cubes and the time left. */
void name_cube_draw(void)
{
    char buf[0x100];
    unsigned char i;
    unsigned char hi, lo;

    pmg_push_state();
    light_set_direction(0, 0, -1.0f);
    light_set_direct(1.0f);
    light_set_ambient(0, 1.0f);
    view_set_priority(3);
    pmg_new_node();
    mtx_push();
    for (i = 0; i <= name_letter_no; i++) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(-1.5f, 1.0f, 0);
            break;
        case 1:
            mtx_translate(-0.5f, 1.0f, 0);
            break;
        case 2:
            mtx_translate(0.5f, 1.0f, 0);
            break;
        case 3:
            mtx_translate(1.5f, 1.0f, 0);
            break;
        }
        mtx_turn_x(name_cube_xang[i]);
        mtx_turn_y(name_cube_yang[i] - 0x8000);
        pmg_draw_model(letter_models[name_letters[i]].model);
    }
    mtx_pop();
    pmg_pop_state();
    hi = (mode_timer - 0x80) / 64;
    lo = (mode_timer - 0x80) % 64;
    draw_digit_3x2(hi, 0x30, 0x2C, 0);
    draw_picture(0x44, 0x36, 0x2C, 0);
    draw_digit_3x2(lo, 0x37, 0x2C, 0);
}
