/* FUNC 0x69714 0x6A4 */
/* RODATA 0xB24A8 */
#include "camera.h"
#include "letter.h"
#include "pad.h"

extern Camera *camera_ptr;
extern signed char name_letter_step[], name_letter_no;
extern unsigned char sub_mode_request, who_plays;
extern signed char name_letters[];
extern short name_cube_ystep, name_cube_xstep;
extern short name_cube_yang[], name_cube_xang[];
extern float name_cube_slide;
extern int mode_timer;
extern Pad player_pads[];
extern const TurningLetter letter_models[];
extern void name_cube_draw(void), name_cube_done(void);
extern void pmg_push_state(void), pmg_pop_state(void);
extern void light_set_direction(float, float, float);
extern void light_set_direct(float);
extern void light_set_ambient(float, float);
extern void view_set_priority(int), pmg_new_node(void);
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(short);
extern void pmg_draw_model(int);

/* An older name entry with letters on turning cubes: sets it up. */
void name_cube_init(void)
{
    Camera *p = camera_ptr;

    p->xang = 0;
    p->yang = 0;
    p->view_ang = 0x2000;
    p->cam_mode = 0;
    name_letter_step[0] = 0;
    name_letter_no = 0;
    name_cube_ystep = 0;
    name_cube_xstep = 0;
    p->pos.x = 0.0f;
    p->pos.y = 1.0f;
    p->pos.z = 5.0f;
    name_cube_yang[0] = 0;
    name_cube_xang[0] = 0;
    name_letters[0] = 1;
    sub_mode_request = 1;
}

/* The older name entry: turns the cubes with the stick and takes the letters. */
void name_cube_input(void)
{
    int lo = 0, hi = 0;
    int n = who_plays != 1;

    switch (name_letter_no) {
    case 0:
        lo = 1;
        hi = 0x1E;
        break;
    case 1:
    case 2:
        lo = 1;
        hi = 0x1F;
        break;
    case 3:
        lo = 0x1E;
        hi = 0x1F;
        break;
    }
    if (name_cube_xang[name_letter_no] == 0) {
        if (player_pads[n].held & 0x200) {
            name_cube_xstep = -0x1000;
            name_letter_step[0] = -1;
        } else if (player_pads[n].held & 0x100) {
            name_cube_xstep = 0x1000;
            name_letter_step[0] = 1;
        } else if (player_pads[n].held & 0x800) {
            name_cube_ystep = -0x1000;
            name_letter_step[0] = -1;
        } else if (player_pads[n].held & 0x400) {
            name_cube_ystep = 0x1000;
            name_letter_step[0] = 1;
        }
    }
    name_cube_xang[name_letter_no] += name_cube_xstep;
    if (name_cube_xang[name_letter_no] == 0x4000 || name_cube_xang[name_letter_no] == -0x4000) {
        name_cube_xang[name_letter_no] += 0x8000;
        name_letters[name_letter_no] += name_letter_step[0];
        if (name_letters[name_letter_no] < lo)
            name_letters[name_letter_no] = hi;
        if (name_letters[name_letter_no] > hi)
            name_letters[name_letter_no] = lo;
        name_letter_step[0] = 0;
    } else if (name_cube_xang[name_letter_no] == 0)
        name_cube_xstep = 0;
    name_cube_yang[name_letter_no] += name_cube_ystep;
    if (name_cube_yang[name_letter_no] == 0x4000 || name_cube_yang[name_letter_no] == -0x4000) {
        name_cube_yang[name_letter_no] += 0x8000;
        name_letters[name_letter_no] += name_letter_step[0];
        if (name_letters[name_letter_no] < lo)
            name_letters[name_letter_no] = hi;
        if (name_letters[name_letter_no] > hi)
            name_letters[name_letter_no] = lo;
        name_letter_step[0] = 0;
    } else if (name_cube_yang[name_letter_no] == 0)
        name_cube_ystep = 0;
    name_cube_draw();
    if (mode_timer <= 0x80)
        name_cube_done();
    if (player_pads[n].pressed & 0xE0) {
        switch (letter_models[name_letters[name_letter_no]].model) {
        case 0x125C:
            name_letter_no--;
            break;
        case 0x12C4:
            name_cube_done();
            break;
        default:
            name_cube_xang[name_letter_no] = name_cube_yang[name_letter_no] = 0;
            name_cube_xstep = name_cube_ystep = 0;
            name_letter_no++;
            name_cube_xang[name_letter_no] = name_cube_yang[name_letter_no] = 0;
            name_letters[name_letter_no] = name_letter_no == 3 ? 0x1E : name_letters[name_letter_no - 1];
            break;
        }
    } else if (player_pads[n].pressed & 0x10) {
        if (name_letter_no > 0)
            name_letter_no--;
    }
}

/* The older name entry: the finished name moves to the middle. */
void name_cube_show(void)
{
    unsigned char i;

    pmg_push_state();
    light_set_direction(0, 0, -1.0f);
    light_set_direct(1.0f);
    light_set_ambient(0, 1.0f);
    view_set_priority(3);
    pmg_new_node();
    mtx_push();
    i = 0;
    if (name_cube_slide <= 0.0)
        name_cube_slide += 0.01;
    while (i <= name_letter_no) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(name_cube_slide - 1.0, 1.0f, 0);
            break;
        case 1:
            mtx_translate(name_cube_slide + 0.0, 1.0f, 0);
            break;
        case 2:
            mtx_translate(name_cube_slide + 1.0, 1.0f, 0);
            break;
        }
        mtx_turn_y(-0x8000);
        pmg_draw_model(letter_models[name_letters[i]].model);
        i++;
    }
    mtx_pop();
    pmg_pop_state();
}
