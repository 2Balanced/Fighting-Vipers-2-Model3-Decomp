/* FUNC 0x647A0 0x3094 */
/* RODATA 0xB1A38 */
/* DATA 0x2797A4 */

/* The arena: floor, walls and posts */

#include "camera.h"
#include "coli.h"
#include "stage.h"
#include "player.h"
#include "vec.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef struct {
    int v[4];
} Keys;

typedef struct {
    short standing;                     /* 0x0 */
    short lying;                        /* 0x2 */
    int bit;                            /* 0x4 */
} Piece;                                /* 0x8 */

extern unsigned char stage_no, who_plays, drawing_view_2, main_mode, sub_mode, round_no;
extern int arena_view_bits, vblank_count, knocked_pieces, unused_after_tower_view_boxes[], ground_clip_1[][7];
extern int sub_mode_mask;
extern int debug_switches;
extern float arena_scale, stage_x, cage_height, museum_light, scratch_mtx[12], view_window_left;
extern float view_window_top, view_window_right, view_window_bottom;
extern Coli *coli_ptr;
extern Player *player0_ptr, *player1_ptr;
extern short light_xang, light_yang;
extern unsigned short exhibit_yang;
extern char models_to_send[];
extern unsigned int view_angle;
extern Camera *camera_ptr;

extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern void mtx_move_y(float);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void pmg_push_state(void);
extern void pmg_pop_state(void);
extern void pmg_new_node(void);
extern void view_set_priority(int);
extern void mtx_set_translate(float, float, float);
extern void light_set_direct(float);
extern void light_set_ambient(float, float);
extern void mtx_mul(float *);
extern void mtx_move_z(float);
extern void light_set_direction(float, float, float);
extern void mtx_store(float *);
extern void mtx_scale(float, float, float);
extern double tan_angle(int);
extern void mtx_point_to(Vec3 *, float, float, float);
extern int send_models();
extern void mtx_turn_x(short);
extern void mtx_turn_y(short);
extern void mtx_turn_z(short);

void arena_show_all_walls(void);
void wall_chains_swing(unsigned char i);
void draw_model_if_visible(int, Vec3 *);
void points_outside_view(int n, Vec3 *v, unsigned char *out);

/* What the arena shows

   all_walls_shown is 1 when walls are drawn from every side. The rest belongs to the chains on the
   walls of the stage ROOM_00, which swing after a blow: angle, direction and how often, for each
   wall. */

float wall_view_margin = 0;

unsigned char all_walls_shown = 0;

short chain_angles[5] = {0};

unsigned char chain_directions[] = {0, 0, 0, 0};

unsigned char chain_swings[] = {0, 0, 0, 0};

/* The eight corners of a box, seen from the middle of its floor. */
float box_corners[] = {
    -1.0, 0, -1.0, -1.0, 0, 1.0, 1.0, 0, 1.0, 1.0, 0, -1.0, -1.0, 1.0, -1.0, -1.0, 1.0, 1.0,
    1.0, 1.0, 1.0, 1.0, 1.0, -1.0,
};

/* Floor, walls and corners of the arenas

   By the number of the stage; the stages without a fight have none. arena_find_visible_walls
   works out each frame which walls the camera sees, from which side, and keeps it in
   arena_view_bits. The tables of bits say where; they have the first wall once more at their
   end, so that the walls can be taken in pairs. */

/* The models of the floor, of the post in a corner and of a second floor. */
const Floor arena_floors[] = {
    {1596, -1, -1},
    {1578, 1577, -1},
    {1709, 1713, -1},
    {1512, 1511, -1},
    {1521, 1520, -1},
    {1595, -1, -1},
    {1538, 1537, -1},
    {1525, 1610, 1526},
    {1495, 1494, -1},
    {1602, 1600, -1},
    {1607, 1606, 1605},
    {1692, 1688, 1687},
    {1811, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {1521, 1520, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
    {-1, -1, -1},
};

/* The models of the walls 0 to 3. */
const short arena_walls[][4] = {
    {-1, -1, -1, -1},
    {1576, 1576, 1576, 1576},
    {1711, 1703, 1705, 1708},
    {1510, 1510, 1510, 1510},
    {1519, 1519, 1519, 1519},
    {1594, 1593, 1594, 1593},
    {1536, 1536, 1536, 1536},
    {1805, 1808, 1804, 1802},
    {1493, 1493, 1493, 1493},
    {1597, 1597, 1597, 1597},
    {1604, 1604, 1604, 1604},
    {1680, 1680, 1680, 1680},
    {1810, 1810, 1810, 1810},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {1519, 1519, 1519, 1519},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
    {-1, -1, -1, -1},
};

/* How far out the walls are for this test: 1.0 is the edge of the ring. */
const float arena_wall_scale[] = {
    1.0, 1.0, 1.0, 1.0, 0.9916667, 0.95, 0.93333334, 0.98333335, 1.0, 1.0, 0.98333335,
    0.98333335, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0,
};

/* The wall is seen from inside. */
const int wall_inside_bits[] = {0x80000000, 0x40000000, 0x20000000, 0x10000000, 0x80000000};

/* The corner behind the wall is seen. */
const int corner_seen_bits[] = {0x80000, 0x40000, 0x20000, 65536, 0x80000};

/* The corner behind the wall, when both walls beside it are broken. */
const int corner_open_bits[] = {32768, 16384, 8192, 4096, 32768};

/* The wall is broken. */
const int wall_broken_bits[] = {0x8000000, 0x4000000, 0x2000000, 0x1000000, 0x8000000};

/* The same bits in the order of wall_break_bits. */
const int wall_broken_bits_coli[] = {0x8000000, 0x1000000, 0x2000000, 0x4000000, 0x8000000};

/* The wall is seen from outside, or not at all. */
const int wall_outside_bits[] = {0x800000, 0x400000, 0x200000, 0x100000, 0x800000};

/* The bits for broken walls in wall_break of the record of the collision task
   (coli_ptr). */
const int wall_break_bits[] = {1, 2, 4, 8};

/* By stage, 1: a wall that is seen from outside is turned round, so that its face shows. Stage 18
   has walls too and reads behind the end, where a 0 stands. */
const unsigned char turned_walls_stages[] = {0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0};

/* Works out which walls and corners of the arena the camera sees, from which side, and which walls
   are broken, into arena_view_bits. idx has the four corners of each wall, but the last one of the
   third wall should be 6: a slip of the original. */
void arena_find_visible_walls(void)
{
    float v[4][2] = { { 0, -6.0f }, { -6.0f, 0 }, { 0, 6.0f }, { 6.0f, 0 } };
    Vec3 d;
    float p[24];
    unsigned char idx[4][4] = { { 0, 3, 7, 4 }, { 1, 0, 4, 5 }, { 2, 1, 5, 4 }, { 3, 2, 6, 7 } };
    unsigned char out[8];
    Camera *cam = camera_ptr;
    float cx, cz, x, z;
    unsigned int i;

    arena_view_bits = 0;
    arena_scale = stage_x / 6.0;
    cx = cam->pos.x;
    cz = cam->pos.z;
    mtx_push();
    if (who_plays == 3 && camera_ptr->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(camera_ptr->view2);
    else
        mtx_load(cam->view);
    mtx_vec_to(&d, 0, 0, -1.0f);
    for (i = 0; i < 8; i++) {
        p[i * 3] = box_corners[i * 3] * stage_x;
        p[i * 3 + 1] = box_corners[i * 3 + 1] * cage_height;
        p[i * 3 + 2] = box_corners[i * 3 + 2] * stage_x;
    }
    points_outside_view(8, p, out);
    mtx_pop();
    for (i = 0; i < 4; i++) {
        z = arena_scale * v[i][1] * arena_wall_scale[stage_no] - cz;
        z += wall_view_margin;
        x = arena_scale * v[i][0] * arena_wall_scale[stage_no] - cx;
        x += wall_view_margin;
        if (x * v[i][0] + z * v[i][1] > 0.0f
            && (out[idx[i][0]] & out[idx[i][1]] & out[idx[i][2]] & out[idx[i][3]]) == 0) {
            arena_view_bits |= wall_inside_bits[i];
            arena_view_bits &= ~wall_outside_bits[i];
        } else {
            arena_view_bits &= ~wall_inside_bits[i];
            arena_view_bits |= wall_outside_bits[i];
        }
    }
    for (i = 0; i < 4; i++) {
        if (coli_ptr->wall_break & wall_break_bits[i])
            arena_view_bits |= wall_broken_bits_coli[i];
    }
    arena_show_all_walls();
    if (all_walls_shown == 0) {
        for (i = 0; i < 4; i++) {
            x = p[i * 3] - wall_view_margin - cx;
            z = p[i * 3 + 2] - wall_view_margin - cz;
            if (x * p[i * 3] + z * p[i * 3 + 2] > 0.0f && (out[i] & out[i + 4]) == 0)
                arena_view_bits |= corner_seen_bits[i];
        }
    } else {
        for (i = 0; i < 4; i++)
            arena_view_bits |= corner_seen_bits[i];
    }
    for (i = 0; i < 4; i++) {
        if ((arena_view_bits & wall_broken_bits[i]) && (arena_view_bits & wall_broken_bits[i + 1])) {
            arena_view_bits &= ~corner_seen_bits[i];
            arena_view_bits |= corner_open_bits[i];
        }
    }
}

/* Draws the floor. */
void arena_draw_floor(void)
{
    if (arena_floors[stage_no].floor >= 0) {
        mtx_push();
        switch (stage_no) {
        case 1:
            mtx_move_y(-0.018f);
            break;
        case 10:
        case 11:
            mtx_move_y(-0.01f);
            break;
        }
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        pmg_draw_model(arena_floors[stage_no].floor);
        mtx_pop();
    }
}

/* Draws the second floor, where a stage has one. */
void arena_draw_floor_2(void)
{
    if (arena_floors[stage_no].floor2 >= 0) {
        mtx_push();
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        pmg_draw_model(arena_floors[stage_no].floor2);
        mtx_pop();
    }
}

/* Draws the posts in the corners. */
void arena_draw_posts(void)
{
    unsigned char i = 0;

    if (arena_floors[stage_no].post >= 0) {
        mtx_push();
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        for (; i <= 3; i++) {
            if (arena_view_bits & corner_seen_bits[i])
                pmg_draw_model(arena_floors[stage_no].post);
            mtx_turn_y(0x4000);
        }
        mtx_pop();
    }
}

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

/* Whether all walls are drawn, also those between camera and fighters: outside the fight and in
   some shots. */
void arena_show_all_walls(void)
{
    int mode = main_mode;

    all_walls_shown = 1;
    switch (mode) {
    case 6: case 7: case 8: case 9: case 10: case 11:
    case 20: case 21:
        break;
    default:
        return;
    }
    all_walls_shown = 0;
    if (mode != 7)
        return;
    switch (sub_mode) {
    case 4: case 5: case 16:
        all_walls_shown = 1;
        break;
    case 6: case 7: case 8:
        if (round_no == 1 && camera_ptr->cam_mode == 3)
            all_walls_shown = 1;
        break;
    }
}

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
    unsigned char s[4][4] = { { 0, 3, 7, 4 }, { 1, 0, 4, 5 }, { 2, 1, 5, 4 }, { 3, 2, 6, 7 } };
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
            if (!(out[s[i][0]] & out[s[i][1]] & out[s[i][2]] & out[s[i][3]]))
                pmg_draw_model(no[i]);
        }
    }
}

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

/* The shadows of the walls and corners of the stage HANGAR, as long as these stand, and two pillars
   behind wall 0 when the camera sees it. */
void hangar_draw_shadows(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (all_walls_shown | (arena_view_bits & 0x80000000)) {
        pmg_draw_model(0x8c8);
        pmg_draw_model(0x8c9);
    }
    if (!(arena_view_bits & 0x8000000))
        pmg_draw_model(0x70e);
    if (!(arena_view_bits & 0x4000000))
        pmg_draw_model(0x70b);
    if (!(arena_view_bits & 0x2000000))
        pmg_draw_model(0x70f);
    if (!(arena_view_bits & 0x1000000))
        pmg_draw_model(0x711);
    if (!(arena_view_bits & 0x8000)) {
        pmg_draw_model(0x796);
        pmg_draw_model(0x78f);
    }
    if (!(arena_view_bits & 0x4000))
        pmg_draw_model(0x788);
    if (!(arena_view_bits & 0x2000)) {
        pmg_draw_model(0x7a5);
        pmg_draw_model(0x784);
    }
    if (!(arena_view_bits & 0x1000))
        pmg_draw_model(0x7ae);
    mtx_pop();
}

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

/* The pillars at the corners of the stage STORE, when the camera sees them. */
void store_draw_corners(void)
{
    mtx_push();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    if (arena_view_bits & 0x80000)
        pmg_draw_model(0x769);
    if (arena_view_bits & 0x40000)
        pmg_draw_model(0x768);
    if (arena_view_bits & 0x20000)
        pmg_draw_model(0x767);
    if (arena_view_bits & 0x10000)
        pmg_draw_model(0x76a);
    mtx_pop();
}

/* The six helicopters around the ring of the stage HANGAR, whole or, once a fighter was thrown into
   them, broken in two. */
void hangar_draw_pieces(void)
{
    float lx, ly, lz;

    pmg_push_state();
    light_set_direct(1.0f);
    light_set_ambient(1.0f, 1.0f);
    lx = 0.4697f;
    ly = -0.4839f;
    lz = 0.7205f;
    if (all_walls_shown | (arena_view_bits & 0x20000000)) {
        if (knocked_pieces & 1) {
            mtx_push();
            mtx_set_translate(-12.0f, 2.5f, 9.0f);
            mtx_turn_y(0x71C7);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else {
            pmg_draw_model(0x6BE);
        }
        if (knocked_pieces & 2) {
            mtx_push();
            mtx_set_translate(-3.4f, 2.5f, 10.7f);
            mtx_turn_y(0x6000);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else if (camera_ptr->cam_mode != 3) {
            pmg_draw_model(0x6BF);
        }
        if (knocked_pieces & 4) {
            mtx_push();
            mtx_set_translate(5.0f, 2.5f, 14.1f);
            mtx_turn_y(0x4E38);
            pmg_draw_model(0x706);
            mtx_translate(0, 0, -6.4f);
            pmg_draw_model(0x701);
            mtx_pop();
        } else if (camera_ptr->cam_mode != 3) {
            pmg_draw_model(0x6BC);
        }
    }
    lx = 0.011f;
    ly = -0.4512f;
    lz = -0.8923f;
    if (knocked_pieces & 8) {
        mtx_push();
        mtx_set_translate(18.4f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (camera_ptr->cam_mode != 3) {
        pmg_draw_model(0x6BD);
    }
    if (knocked_pieces & 0x10) {
        mtx_push();
        mtx_set_translate(35.9f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (camera_ptr->cam_mode != 3) {
        pmg_draw_model(0x6C0);
    }
    if (knocked_pieces & 0x20) {
        mtx_push();
        mtx_set_translate(53.4f, 2.5f, -8.5f);
        mtx_turn_y(0xC000);
        pmg_draw_model(0x706);
        mtx_translate(0, 0, -6.4f);
        pmg_draw_model(0x701);
        mtx_pop();
    } else if (camera_ptr->cam_mode != 3) {
        pmg_draw_model(0x6C1);
    }
    pmg_pop_state();
}

/* The shadows of the walls that still stand, by where the light comes from. */
void arena_draw_wall_shadows(void)
{
    unsigned char i;
    unsigned short a;

    mtx_push();
    mtx_identity();
    mtx_scale_x(arena_scale);
    mtx_scale_z(arena_scale);
    mtx_mul(g->shadow_mtx[0]);
    a = light_yang + 0x4000;
    if (light_xang + 0x4000 > 0x8000)
        mtx_turn_y(0x8000);
    for (i = 0; i < 4; i++) {
        if (!(arena_view_bits & wall_broken_bits[i]) & (a < 0x8000)) {
            mtx_push();
            mtx_move_z(-6.0f);
            pmg_draw_model(0x773);
            if (!(arena_view_bits & corner_open_bits[i]) & (a > 0x4000))
                pmg_draw_model(0x825);
            mtx_pop();
        }
        mtx_turn_y(0x4000);
        a -= 0x4000;
    }
    mtx_pop();
}

/* 14 pieces around the ring of WESTERN, houses, fences, a trough, barrels and a wagon: the model of
   each while it stands, the one once it lies (-1: none), and its bit in knocked_pieces. */
Piece western_pieces[] = {
    {1976, 1972, 1},
    {1977, 1971, 2},
    {1979, 1975, 4},
    {1980, 1973, 8},
    {1983, 1968, 16},
    {1985, 1967, 32},
    {1992, 1970, 64},
    {1999, 1969, 128},
    {1926, 1965, 256},
    {1930, 1964, 512},
    {1929, -1, 1024},
    {1925, 1989, 2048},
    {1932, 1991, 8192},
    {1946, 1987, 32768},
};

/* Boxes around nine large models of the stage TOWER

   tower_draw_parts draws a model only when a corner of its box can be seen. */

/* The eight corners of each box. */
Vec3 tower_view_boxes[][8] = {
    {{-204.73, -872.6, -232.03}, {-204.73, -872.6, 204.73}, {-204.73, 150.09, -232.03},
        {-204.73, 150.09, 204.73}, {224.12, -872.6, -232.03}, {224.12, -872.6, 204.73},
        {224.12, 150.09, -232.03}, {224.12, 150.09, 204.73}},
    {{-166.36, 116.24, -181.38}, {-166.36, 116.24, 60.24}, {-166.36, 257.18, -181.38},
        {-166.36, 257.18, 60.24}, {55.33, 116.24, -181.38}, {55.33, 116.24, 60.24},
        {55.33, 257.18, -181.38}, {55.33, 257.18, 60.24}},
    {{-45.19, 230.97, -50.22}, {-45.19, 230.97, 151.53}, {-45.19, 369.04, -50.22},
        {-45.19, 369.04, 151.53}, {46.36, 230.97, -50.22}, {46.36, 230.97, 151.53},
        {46.36, 369.04, -50.22}, {46.36, 369.04, 151.53}},
    {{-36.88, 349.89, -37.91}, {-36.88, 349.89, 38.98}, {-36.88, 494.91, -37.91},
        {-36.88, 494.91, 38.98}, {37.37, 349.89, -37.91}, {37.37, 349.89, 38.98},
        {37.37, 494.91, -37.91}, {37.37, 494.91, 38.98}},
    {{-26.99, 477.05, -29.3}, {-26.99, 477.05, 28.73}, {-26.99, 859.42, -29.3},
        {-26.99, 859.42, 28.73}, {27.49, 477.05, -29.3}, {27.49, 477.05, 28.73},
        {27.49, 859.42, -29.3}, {27.49, 859.42, 28.73}},
    {{170.8, -124.4, -1.71}, {170.8, -124.4, 48.29}, {170.8, 124.5, -1.71},
        {170.8, 124.5, 48.29}, {220.8, -124.4, -1.71}, {220.8, -124.4, 48.29},
        {220.8, 124.5, -1.71}, {220.8, 124.5, 48.29}},
    {{-17.43, -180.4, -206.24}, {-17.43, -180.4, -156.24}, {-17.43, 180.5, -206.24},
        {-17.43, 180.5, -156.24}, {32.57, -180.4, -206.24}, {32.57, -180.4, -156.24},
        {32.57, 180.5, -206.24}, {32.57, 180.5, -156.24}},
    {{-190.69, -240.4, -19.13}, {-190.69, -240.4, 30.87}, {-190.69, 240.5, -19.13},
        {-190.69, 240.5, 30.87}, {-140.69, -240.4, -19.13}, {-140.69, -240.4, 30.87},
        {-140.69, 240.5, -19.13}, {-140.69, 240.5, 30.87}},
    {{-8.07, -300.4, 124.1}, {-8.07, -300.4, 174.1}, {-8.07, 300.5, 124.1},
        {-8.07, 300.5, 174.1}, {41.93, -300.4, 124.1}, {41.93, -300.4, 174.1},
        {41.93, 300.5, 124.1}, {41.93, 300.5, 174.1}},
};

/* The pieces around the ring of the stage WESTERN, standing or knocked down: houses, fences, barrels,
   a cut-out cowboy, and a big figure with a hat that sways slowly. */
void western_draw_pieces(void)
{
    int v = knocked_pieces;
    unsigned char i;
    short t;
    Piece *e;

    if (all_walls_shown | (arena_view_bits & 0x20000000)) {
        if (!(v & 0x10000))
            pmg_draw_model(0x8CA);
        mtx_push();
        mtx_identity();
        mtx_translate(-4.2f, 0.0f, 10.6f);
        mtx_turn_y(-0x160B);
        t = (vblank_count & 0x3FF) - 0x200;
        t = abs(t);
        mtx_turn_z((t - 0x100) << 3);
        if (!(v & 0x1000))
            pmg_draw_model(0x793);
        mtx_pop();
    }
    if (all_walls_shown | (arena_view_bits & 0x80000000))
    {
        if (v & 0x4000)
            pmg_draw_model(0x7C2);
        else
            pmg_draw_model(0x7A2);
    }
    for (i = 0, e = western_pieces; i < 14; i++, e++) {
        if (v & e->bit) {
            if (e->lying > 0)
                pmg_draw_model(e->lying);
        } else
            pmg_draw_model(e->standing);
    }
}

/* The four exhibits of the stage MUSEUM on their turning stands, each in its own light: the skeleton
   of a dinosaur, an early aeroplane, a space station and a steam engine. */
void museum_draw_exhibits(void)
{
    mtx_push();
    if (main_mode == 7 && (sub_mode_mask & 0x3800000) && round_no == 1) {
        exhibit_yang = 0;
        museum_light = who_plays == 3 ? 0.0f : 1.0f;
    } else {
        museum_light += 0.015625f;
        if (museum_light >= 1.0) {
            museum_light = 1.0f;
            if (!(debug_switches & 0x4000000) && knocked_pieces == 0)
                exhibit_yang += 0x20;
        }
    }
    mtx_identity();
    if (ground_clip_1[1][3] == 0) {
        pmg_push_state();
        light_set_direction(-0.3471f, -0.3863f, -0.8546f);
        light_set_direct(museum_light);
        light_set_ambient(0, 1.0f);
        pmg_new_node();
        mtx_push();
        mtx_translate(0, -0.75f, -17.0f);
        mtx_turn_y(exhibit_yang - 0x2000);
        if (!(knocked_pieces & 1) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x826);
        pmg_pop_state();
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (ground_clip_1[3][1] == 0) {
        pmg_push_state();
        if (camera_ptr->cam_mode != 3) {
            light_set_direction(-0.854f, -0.3863f, -0.3484f);
            light_set_direct(1.0f);
            light_set_ambient(0.6f, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(-17.0f, -0.75f, 0);
        mtx_turn_y(exhibit_yang + 0x6000);
        if (!(knocked_pieces & 8) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x828);
        pmg_pop_state();
        mtx_turn_y(0x4000);
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (ground_clip_1[5][3] == 0) {
        pmg_push_state();
        if (camera_ptr->cam_mode != 3) {
            light_set_direction(0.3471f, -0.3863f, 0.8546f);
            light_set_direct(1.0f);
            light_set_ambient(0, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(0, -0.75f, 17.0f);
        mtx_turn_y(exhibit_yang - 0x6000);
        if (!(knocked_pieces & 4) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x82A);
        pmg_pop_state();
        mtx_turn_y(0x4000);
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    if (ground_clip_1[3][5] == 0) {
        pmg_push_state();
        if (camera_ptr->cam_mode != 3) {
            light_set_direction(0.836f, -0.4311f, -0.3395f);
            light_set_direct(1.0f);
            light_set_ambient(0, 1.0f);
            pmg_new_node();
        }
        mtx_push();
        mtx_translate(17.0f, -0.75f, 0);
        mtx_turn_y(exhibit_yang - 0x6000);
        if (!(knocked_pieces & 2) && camera_ptr->cam_mode != 3)
            pmg_draw_model(0x82B);
        pmg_pop_state();
        pmg_draw_model(0x82C);
        mtx_pop();
    }
    mtx_pop();
}

/* A helicopter at a place and two angles, with turning rotors and a beam of light. */
void draw_helicopter(float x, float y, float z, short a, short b)
{
    Vec3 v[8] = {
        { -19.0f, -2.9f, -14.6f }, { 14.9f, -2.9f, -14.6f }, { 14.9f, -2.9f, 14.6f }, { -19.0f, -2.9f, 14.6f },
        { -19.0f, 4.1f, -14.6f }, { 14.9f, 4.1f, -14.6f }, { 14.9f, 4.1f, 14.6f }, { -19.0f, 4.1f, 14.6f }
    };
    unsigned char out[8];
    Camera *p = camera_ptr;
    unsigned char all;
    int i;

    mtx_push();
    if (who_plays == 3 && p->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(p->view2);
    else
        mtx_load(p->view);
    all = 0xFF;
    mtx_translate(x, y, z);
    points_outside_view(8, v, out);
    mtx_pop();
    for (i = 0; i < 8; i++)
        all &= out[i];
    mtx_push();
    mtx_translate(x, y, z);
    mtx_turn_x(a);
    mtx_turn_y(b);
    mtx_turn_z(a);
    mtx_store(scratch_mtx);
    if (all == 0) {
        pmg_draw_model(0x716);
        mtx_load(scratch_mtx);
        mtx_translate(0.3f, 4.0f, 0);
        mtx_turn_y((unsigned short)vblank_count << 13);
        pmg_draw_model(0x72F);
        mtx_load(scratch_mtx);
        mtx_translate(-16.8f, 1.85f, -0.8f);
        mtx_turn_z((unsigned short)vblank_count << 13);
        pmg_draw_model(0x72B);
    }
    mtx_load(scratch_mtx);
    mtx_translate(5.0f, -3.3f, 0);
    pmg_draw_model(0x721);
    mtx_pop();
}

/* Two vectors that nothing uses: the first is 1 long, the second is 121, 231 and 2 of 255

   No code and no table points here. */

const float unused_vec3_pair[] = {-0.3333, -0.3032, 0.8927, 0.4745, 0.9059, 0.0078};

/* The columns outside the ring of the stage ROOM_00, some of them broken: a model at two of the walls
   and one at each corner, when the camera sees them. */
void room_00_draw_surroundings(void)
{
    mtx_push();
    if (arena_view_bits < 0)
        pmg_draw_model(0x953);
    if (arena_view_bits & 0x80000)
        pmg_draw_model(0x955);
    if (arena_view_bits & 0x40000)
        pmg_draw_model(0x951);
    if (arena_view_bits & 0x20000000)
        pmg_draw_model(0x952);
    if (arena_view_bits & 0x20000)
        pmg_draw_model(0x950);
    if (arena_view_bits & 0x10000)
        pmg_draw_model(0x954);
    mtx_pop();
}

/* Three walls of the building around the ring of the stage STORE, until they are knocked down. */
void store_draw_pieces(void)
{
    int flags = knocked_pieces;

    if ((all_walls_shown | (arena_view_bits & 0x40000000)) != 0 && !(flags & 2))
        pmg_draw_model(0x5f8);
    if ((all_walls_shown | (arena_view_bits & 0x20000000)) != 0 && !(flags & 8))
        pmg_draw_model(0x5fa);
    if ((all_walls_shown | (arena_view_bits & 0x10000000)) != 0 && !(flags & 4))
        pmg_draw_model(0x5f9);
}

/* The four jets around the ring of the stage AC_CARRIER, until a fighter was thrown into them. */
void ac_carrier_draw_pieces(void)
{
    int flags = knocked_pieces;

    pmg_push_state();
    if (camera_ptr->cam_mode != 3) {
        if ((all_walls_shown | (arena_view_bits & 0x40000000)) != 0 && !(flags & 1))
            pmg_draw_model(0x6a5);
        if (!(flags & 4))
            pmg_draw_model(0x6a2);
        if (!(flags & 8))
            pmg_draw_model(0x6a0);
        if (!(flags & 0x10))
            pmg_draw_model(0x69f);
    }
    pmg_pop_state();
}

/* Four searchlights far away in the stage TOWER: beams that lean over and turn. */
void tower_draw_far_lights(void)
{
    FarSearchlight tbl[4] = {
        { 111.7f, 95.3f, 3759.9f, 0, 5033 },
        { 460.0f, 95.3f, 3469.5f, 16384, 5033 },
        { 292.1f, 84.3f, 3435.0f, 32768, 5033 },
        { 30.8f, 84.3f, 3525.0f, 49152, 5033 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(tbl[i].x, tbl[i].y, tbl[i].z);
        mtx_scale(100.0f, 100.0f, 100.0f);
        mtx_turn_y(tbl[i].yang + ((unsigned short)vblank_count << 7));
        mtx_turn_z(0x2000);
        pmg_draw_model(tbl[i].model);
        mtx_pop();
    }
}

/* Four searchlights far away in the stage BUILDING: beams that lean over and turn. */
void building_draw_far_lights(void)
{
    FarSearchlight v[4] = {
        { 1075.6f, 69.8f, 3976.4f, 0, 5032 },
        { 951.6f, 62.5f, 3951.2f, 16384, 5032 },
        { 759.9f, 62.5f, 4017.2f, 32768, 5032 },
        { 819.3f, 69.8f, 4189.5f, 49152, 5032 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(v[i].x, v[i].y, v[i].z);
        mtx_scale(100.0f, 100.0f, 100.0f);
        mtx_turn_y(v[i].yang + (unsigned short)vblank_count * 0x80);
        mtx_turn_z(0x2000);
        pmg_draw_model(v[i].model);
        mtx_pop();
    }
}

/* Four searchlights far away in the film of the attract mode: beams that lean over and turn. */
void demo_draw_far_lights(void)
{
    FarSearchlight arr[4] = {
        { 919.8f, 34.9f, 2813.6f, 0, 2459 },
        { 858.3f, 31.2f, 2800.9f, 16384, 2459 },
        { 762.5f, 31.2f, 2834.0f, 32768, 2459 },
        { 792.1f, 34.9f, 2920.1f, 49152, 2459 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(arr[i].x, arr[i].y, arr[i].z);
        mtx_scale(10.0f, 10.0f, 10.0f);
        mtx_turn_y(arr[i].yang + ((unsigned short)vblank_count << 7));
        mtx_turn_z(0x2000);
        pmg_draw_model(arr[i].model);
        mtx_pop();
    }
}

/* Sends the models of the list models_to_send to the memory of the graphics
   board. */
int send_listed_models(void)
{
    int r;

    r = send_models(models_to_send);
    return r;
}

/* Draws nine models of the stage, each if its box (eight corners in tower_view_boxes) is
   in view. */
void tower_draw_parts(void)
{
    Camera *o;

    mtx_store(scratch_mtx);
    o = camera_ptr;
    mtx_push();
    if (who_plays == 3 && o->cam_mode == 3 && drawing_view_2 != 0)
        mtx_load(o->view2);
    else
        mtx_load(o->view);
    mtx_mul(scratch_mtx);
    draw_model_if_visible(0x65A, tower_view_boxes[0]);
    draw_model_if_visible(0x654, tower_view_boxes[1]);
    draw_model_if_visible(0x657, tower_view_boxes[2]);
    draw_model_if_visible(0x64F, tower_view_boxes[3]);
    draw_model_if_visible(0x651, tower_view_boxes[4]);
    draw_model_if_visible(0x659, tower_view_boxes[5]);
    draw_model_if_visible(0x653, tower_view_boxes[6]);
    draw_model_if_visible(0x656, tower_view_boxes[7]);
    draw_model_if_visible(0x64E, tower_view_boxes[8]);
    mtx_pop();
}

/* Draws model a unless all eight corners of its box at b lie beyond one edge of the view.
   v is an unsigned char: as an int the `and` takes its operands the other way round. The
   declaration inside the function hides the prototype: the original clears cr1 before this call
   (no prototype in scope) but not before demo_draw_far_lights's. */
void draw_model_if_visible(int a, Vec3 *b)
{
    extern void pmg_draw_model();
    unsigned char buf[8];
    int i;
    unsigned char v;

    points_outside_view(8, b, buf);
    v = 0xff;
    for (i = 0; i < 8; i++)
        v = buf[i] & v;
    if (v == 0) {
        mtx_push();
        mtx_load(scratch_mtx);
        pmg_draw_model(a);
        mtx_pop();
    }
}

/* Writes for each of the n points at v which edges of the view it lies beyond. */
void points_outside_view(int n, Vec3 *v, unsigned char *out)
{
    Vec3 p;
    float w;
    float h = (view_window_bottom - view_window_top) / (view_window_right - view_window_left);
    float k = tan_angle(view_angle >> 1) * 1.5;
    float x, y, z;
    int i;
    unsigned char c;

    w = 1.0f;
    for (i = 0; i < n; i++) {
        mtx_point_to(&p, v->x, v->y, v->z);
        v++;
        z = p.z;
        x = -p.x / (z * k);
        y = -p.y / (z * k);
        c = 0;
        if (z > 0)
            c = 0x1F;
        if (x < -w)
            c |= 1;
        if (w < x)
            c |= 2;
        if (y < -h)
            c |= 8;
        if (h < y)
            c |= 4;
        *out++ = c;
    }
}

/* The lights at the four corners of the stage TOWER, which swing. */
void tower_draw_searchlights(void)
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
            pmg_draw_model(0x14AF);
            mtx_pop();
        }
        c = 0x4000 + t * 16;
        mtx_translate(-8.4f, -0.8f, -8.4f);
        mtx_turn_y(a);
        mtx_turn_x(c);
        pmg_draw_model(0x14AF);
        mtx_pop();
        mtx_turn_y(0x4000);
    }
    mtx_pop();
}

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
