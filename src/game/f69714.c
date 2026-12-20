/* FUNC 0x69714 0x6A4 */
/* RODATA 0xB24A8 */
#include "camera.h"
#include "letter.h"
#include "pad.h"

extern Camera *D_7515C;
extern signed char D_580B49[], D_580B48;
extern unsigned char D_58FD9B, D_58145A;
extern signed char D_580B4C[];
extern short D_580B52, D_580B50;
extern short D_580B5C[], D_580B54[];
extern float D_580B70;
extern int D_58FD54;
extern Pad D_3179CC[];
extern const TurningLetter D_B2230[];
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
    Camera *p = D_7515C;

    p->xang = 0;
    p->yang = 0;
    p->view_ang = 0x2000;
    p->cam_mode = 0;
    D_580B49[0] = 0;
    D_580B48 = 0;
    D_580B52 = 0;
    D_580B50 = 0;
    p->pos.x = 0.0f;
    p->pos.y = 1.0f;
    p->pos.z = 5.0f;
    D_580B5C[0] = 0;
    D_580B54[0] = 0;
    D_580B4C[0] = 1;
    D_58FD9B = 1;
}

/* The older name entry: turns the cubes with the stick and takes the letters. */
void name_cube_input(void)
{
    int lo = 0, hi = 0;
    int n = D_58145A != 1;

    switch (D_580B48) {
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
    if (D_580B54[D_580B48] == 0) {
        if (D_3179CC[n].held & 0x200) {
            D_580B50 = -0x1000;
            D_580B49[0] = -1;
        } else if (D_3179CC[n].held & 0x100) {
            D_580B50 = 0x1000;
            D_580B49[0] = 1;
        } else if (D_3179CC[n].held & 0x800) {
            D_580B52 = -0x1000;
            D_580B49[0] = -1;
        } else if (D_3179CC[n].held & 0x400) {
            D_580B52 = 0x1000;
            D_580B49[0] = 1;
        }
    }
    D_580B54[D_580B48] += D_580B50;
    if (D_580B54[D_580B48] == 0x4000 || D_580B54[D_580B48] == -0x4000) {
        D_580B54[D_580B48] += 0x8000;
        D_580B4C[D_580B48] += D_580B49[0];
        if (D_580B4C[D_580B48] < lo)
            D_580B4C[D_580B48] = hi;
        if (D_580B4C[D_580B48] > hi)
            D_580B4C[D_580B48] = lo;
        D_580B49[0] = 0;
    } else if (D_580B54[D_580B48] == 0)
        D_580B50 = 0;
    D_580B5C[D_580B48] += D_580B52;
    if (D_580B5C[D_580B48] == 0x4000 || D_580B5C[D_580B48] == -0x4000) {
        D_580B5C[D_580B48] += 0x8000;
        D_580B4C[D_580B48] += D_580B49[0];
        if (D_580B4C[D_580B48] < lo)
            D_580B4C[D_580B48] = hi;
        if (D_580B4C[D_580B48] > hi)
            D_580B4C[D_580B48] = lo;
        D_580B49[0] = 0;
    } else if (D_580B5C[D_580B48] == 0)
        D_580B52 = 0;
    name_cube_draw();
    if (D_58FD54 <= 0x80)
        name_cube_done();
    if (D_3179CC[n].pressed & 0xE0) {
        switch (D_B2230[D_580B4C[D_580B48]].model) {
        case 0x125C:
            D_580B48--;
            break;
        case 0x12C4:
            name_cube_done();
            break;
        default:
            D_580B54[D_580B48] = D_580B5C[D_580B48] = 0;
            D_580B50 = D_580B52 = 0;
            D_580B48++;
            D_580B54[D_580B48] = D_580B5C[D_580B48] = 0;
            D_580B4C[D_580B48] = D_580B48 == 3 ? 0x1E : D_580B4C[D_580B48 - 1];
            break;
        }
    } else if (D_3179CC[n].pressed & 0x10) {
        if (D_580B48 > 0)
            D_580B48--;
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
    if (D_580B70 <= 0.0)
        D_580B70 += 0.01;
    while (i <= D_580B48) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(D_580B70 - 1.0, 1.0f, 0);
            break;
        case 1:
            mtx_translate(D_580B70 + 0.0, 1.0f, 0);
            break;
        case 2:
            mtx_translate(D_580B70 + 1.0, 1.0f, 0);
            break;
        }
        mtx_turn_y(-0x8000);
        pmg_draw_model(D_B2230[D_580B4C[i]].model);
        i++;
    }
    mtx_pop();
    pmg_pop_state();
}
