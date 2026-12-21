/* FUNC 0x654B0 0x790 */
/* RODATA 0xB1D80 */
#include "camera.h"
#include "player.h"

typedef struct {
    unsigned char v[4][4];
} Sides;

typedef struct {
    int v[4];
} Keys;

extern const Sides box_side_corners;
extern float arena_scale;
extern unsigned char all_walls_shown, who_plays, drawing_view_2;
extern int arena_view_bits, vblank_count;
extern Camera *camera_ptr;
extern Player *player0_ptr, *player1_ptr;
extern unsigned char chain_swings[], chain_directions[];
extern short chain_angles[];
extern void mtx_push(void), mtx_pop(void), mtx_identity(void), pmg_push_state(void), pmg_pop_state(void),
    pmg_new_node(void);
extern void mtx_scale_x(float), mtx_scale_z(float);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int), view_set_priority(int), mtx_turn_z(short), mtx_turn_y(short),
    mtx_turn_x(short);
extern void mtx_load(float *);
extern void points_outside_view(int, Vec3 *, unsigned char *);

/* The frames outside two walls of the stage FURNACE as long as these stand, a hook on its cable at
   the third, and a big fan far away, which turns. */
void furnace_draw_surroundings(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (all_walls_shown == 0) {
        if ((arena_view_bits & 0x44400000) == 0x40000000) {
            pmg_draw_model(0x63F);
            pmg_draw_model(0x672);
        }
        if ((arena_view_bits & 0x11100000) == 0x10000000) {
            pmg_draw_model(0x63E);
            pmg_draw_model(0x671);
        }
        if (arena_view_bits & 0x20000000) {
            if (camera_ptr->cam_mode != 3) {
                mtx_identity();
                pmg_draw_model(0x62F);
            }
        }
    } else {
        if (!(arena_view_bits & 0x4000000)) {
            pmg_draw_model(0x63F);
            pmg_draw_model(0x672);
        }
        if (!(arena_view_bits & 0x1000000)) {
            pmg_draw_model(0x63E);
            pmg_draw_model(0x671);
        }
        if (camera_ptr->cam_mode != 3) {
            mtx_identity();
            pmg_draw_model(0x62F);
        }
    }
    mtx_identity();
    mtx_translate(0.0f, 7.0f, -360.0f);
    mtx_turn_z(vblank_count << 8);
    pmg_draw_model(0x6C2);
    mtx_pop();
}

static const Keys start_keys = { { 1, 8, 4, 2 } };

/* Turns a piece of the chains on wall i while they swing after a fighter has hit the wall. */
void wall_chains_swing(unsigned char i)
{
    Keys key;
    unsigned short lim[4] = { 0, 0, 0, 0 };
    Player *p = player0_ptr;

    key = start_keys;
    if (p->walls_hit & key.v[i]) {
        chain_swings[i] = 1;
        lim[i] = 0x2000;
    }
    p = player1_ptr;
    if (p->walls_hit & key.v[i]) {
        chain_swings[i] = 1;
        lim[i] = 0x2000;
    }
    if (chain_swings[i] != 0) {
        mtx_turn_x(chain_angles[i]);
        if (chain_directions[i] == 0)
            chain_angles[i] += 0x400;
        else
            chain_angles[i] -= 0x400;
        if (chain_angles[i] > lim[i])
            chain_directions[i] = 1;
        if (chain_angles[i] < -lim[i]) {
            chain_directions[i] = 0;
            chain_swings[i]++;
        }
    }
    lim[i] -= chain_swings[i] * 0x400;
    if (lim[i] == 0)
        chain_swings[i] = 0;
}

/* Two small blocks, model 0x5D4, at the ends of each side of the stage CAPSULE. Where the camera
   doesn't see the wall from inside, they get a display node of their own, with priority 2. */
void capsule_draw_sides(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if ((all_walls_shown | (arena_view_bits & 0x80000000)) == 0) {
        pmg_push_state();
        view_set_priority(2);
        pmg_new_node();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_turn_y(0x4000);
    if ((all_walls_shown | (arena_view_bits & 0x40000000)) == 0) {
        pmg_push_state();
        view_set_priority(2);
        pmg_new_node();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_turn_y(0x4000);
    if ((all_walls_shown | (arena_view_bits & 0x20000000)) == 0) {
        pmg_push_state();
        view_set_priority(2);
        pmg_new_node();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_turn_y(0x4000);
    if ((all_walls_shown | (arena_view_bits & 0x10000000)) == 0) {
        pmg_push_state();
        view_set_priority(2);
        pmg_new_node();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_pop();
}

/* The four walls around the stage CAPSULE, each with a door: those that turn their inner side to the
   camera and are in view. */
void capsule_draw_surroundings(void)
{
    Vec3 p[8];
    float v[24] = {
        -1.0f, 0.0f, -1.0f, -1.0f, 0.0f, 1.0f, 1.0f, 0.0f, 1.0f, 1.0f, 0.0f, -1.0f,
        -1.0f, 1.0f, -1.0f, -1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, -1.0f
    };
    float n[8] = { 0.0f, -1.0f, -1.0f, 0.0f, 0.0f, 1.0f, 1.0f, 0.0f };
    Sides s = box_side_corners;
    unsigned char out[8];
    short no[4] = { 0x5D0, 0x5D3, 0x5D2, 0x5D1 };
    Camera *c = camera_ptr;
    float x = c->pos.x;
    float z = c->pos.z;
    float dx, dz;
    int i;

    mtx_push();
    if (who_plays == 3 && c->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(c->view2);
    else
        mtx_load(c->view);
    for (i = 0; i < 8; i++) {
        p[i].x = v[i * 3] * 12.0;
        p[i].y = v[i * 3 + 1] * 5.0;
        p[i].z = v[i * 3 + 2] * 12.0;
    }
    points_outside_view(8, p, out);
    mtx_pop();
    for (i = 0; i < 4; i++) {
        dx = n[i * 2] * 12.0 - x;
        dz = n[i * 2 + 1] * 12.0 - z;
        if (dx * n[i * 2] * 12.0 + dz * n[i * 2 + 1] * 12.0 > 0.0) {
            if (!(out[s.v[i][0]] & out[s.v[i][1]] & out[s.v[i][2]] & out[s.v[i][3]]))
                pmg_draw_model(no[i]);
        }
    }
}
