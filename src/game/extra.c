/* FUNC 0x6AFE4 0xAB8 */
/* RODATA 0xB2508 */
/* DATA 0x279C04 */

/* The cameras for the name and the result, and the fighters' extra parts */

#include "camera.h"
#include "player.h"
#include "stage.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef struct {
    unsigned short model;               /* 0x0 */
    unsigned short bare;                /* 0x2 */
    unsigned int frame;                 /* 0x4 */
} Shape;

extern Camera *camera_ptr;
extern float name_cam_distance, scratch_mtx[];
extern unsigned short tiles_clear_time[], tiles_name_entry[], tiles_place_nd[], tiles_place_rd[];
extern unsigned short tiles_place_st[], tiles_place_th[], tiles_wins[];
extern unsigned char ranking_place;
extern unsigned int ranking_entries, ranking_time, ranking_wins, debug_switches;
extern int mode_timer;
extern Stage *cur_stage;
extern short name_cam_angle, name_cam_step;

extern void draw_picture(int, int, int, int);
extern void draw_tiles();
extern void draw_digit_3x2(short, short, short, short);
extern float sin_angle(unsigned short);
extern float cos_angle(unsigned short);
extern void mtx_push(void);
extern void model_set_texture_offset(int, int, int);
extern void mtx_pop(void);
extern void mtx_translate(float, float, float);
extern void mtx_store(float *);
extern void mtx_mul(void *);
extern void mtx_turn_z(unsigned short);
extern void mtx_get_pos(Vec3 *);
extern float ground_height(float, float);
extern int atan2_angle(float, float);
extern void mtx_load(float *);
extern void mtx_turn_x(short);
extern void mtx_turn_y(short);
extern void pmg_draw_model(int);

void chest_step(void);
void draw_grace_chest(void);
void draw_jane_chest(void);
void draw_honey_chest(void);
void draw_emi_bear(void);
void draw_worn(PartModel *, PartModel *);
void turn_wheel(unsigned short *, int);

/* Two large digits. */
static inline void put2(unsigned char n, short x, short y)
{
    draw_digit_3x2(n / 10, x, y, 0);
    draw_digit_3x2(n % 10, x + 3, y, 0);
}

/* The same without a 0 in front. */
static inline void put2z(unsigned char n, short x, short y)
{
    if (n / 10)
        draw_digit_3x2(n / 10, x, y, 0);
    draw_digit_3x2(n % 10, x + 3, y, 0);
}

/* Camera mode NAME ENTRY INIT: gets ready for a turn round the origin. */
void cam_name_init(void)
{
    name_cam_angle = 0;
    name_cam_step = 0x80;
    name_cam_distance = 15.0f;
    camera_ptr->xang = 0;
    camera_ptr->yang = 0;
    camera_ptr->view_ang = 0x2000;
    camera_ptr->pos.x = 0;
    camera_ptr->pos.y = 2.0f;
    camera_ptr->pos.z = 15.0f;
    camera_ptr->cam_mode = 0x23;
}

/* Camera mode NAME ENTRY: turns. */
void cam_name(void)
{
    Camera *p;

    p = camera_ptr;
    name_cam_angle += name_cam_step;
    p->pos.x = name_cam_distance * sin_angle(name_cam_angle);
    p->pos.z = name_cam_distance * cos_angle(name_cam_angle);
    p->yang = name_cam_angle;
}

/* Camera mode RESULT INIT. */
void cam_result_init(void)
{
    Camera *p = camera_ptr;

    p->xang = 0;
    p->yang = 0;
    p->view_ang = 0x2000;
    p->cam_mode = 0x21;
    p->pos.x = 0.0f;
    p->pos.y = 2.0f;
    p->pos.z = 15.0f;
}

/* Seven pairs of models, with the upper armour and without it, and the frame of motion 0x942 from
   which on each is shown. The first one that fits is taken. Nothing calls the function. */
const Shape emi_bear_shapes[] = {
    {4842, 4843, 56},
    {4840, 4841, 48},
    {4846, 4847, 40},
    {4844, 4845, 16},
    {4846, 4847, 14},
    {4840, 4841, 10},
    {4842, 4843},
};

/* HONEY's chest without the upper armour in 17 shapes, by chest_shape, which chest_step moves up and
   down. */
const unsigned short honey_chest_models[] = {
    1319, 1323, 1321, 1327, 1325, 1332, 1329, 1337, 1333, 1336, 1328, 1331, 1324, 1326, 1320,
    1322, 1318,
};

/* GRACE's chest without the upper armour in 17 shapes, by chest_shape, which chest_step moves up and
   down. */
const unsigned short grace_chest_models[] = {
    1453, 1457, 1455, 1461, 1459, 1465, 1463, 1468, 1467, 1469, 1464, 1466, 1460, 1462, 1456,
    1458, 1454,
};

/* JANE's chest without the upper armour in 17 shapes, by chest_shape, which chest_step moves up and
   down. */
const unsigned short jane_chest_models[] = {
    1471, 1475, 1473, 1479, 1477, 1483, 1481, 1486, 1484, 1485, 1480, 1482, 1476, 1478, 1472,
    1474, 1470, 0,
};

/* Camera mode RESULT: the camera stays where it is. */
void cam_result(void)
{
}

/* Nothing, and nothing calls it or points to it. It lies between cam_result and player_draw_extra:
   after the camera modes NAME and RESULT, before what only some fighters have. */
void empty_after_cam_result(void)
{
}

/* The models only some fighters have: chests that move, and EMI's bear. */
void player_draw_extra(void)
{
    switch (g->chara) {
    case 0:
        draw_grace_chest();
        break;
    case 6:
        draw_honey_chest();
        break;
    case 5:
        draw_jane_chest();
        break;
    case 11:
        draw_emi_bear();
        break;
    }
}

/* A model at the hips. Nothing calls it. */
void player_draw_extra_hip(void)
{
    char buf[0x20];

    mtx_push();
    mtx_load(g->mtx[0][13]);
    if (g->in_film == 0) {
        model_set_texture_offset(0, g->no * 8, -1);
        pmg_draw_model(g->chest_model);
    }
    mtx_pop();
}

/* EMI's bear, worn like a backpack, and its head, which turns for the laser (motion 0xB64,
   KUMA_LASER_EP; kuma is a bear). */
void draw_emi_bear(void)
{
    short a = -0x4000;
    int b = -0x1000;
    int c;
    short n;

    if (g->in_film == 0) {
        if (g->armor_flag & 4) {
            g->chest_model = 0x553;
            c = 0x550;
        } else {
            g->chest_model = 0x552;
            c = 0x551;
        }
        if (g->mot_num == 0xB64) {
            n = g->mot_coma;
            if (n <= 0x1F)
                a += n * 0x1400;
            else if (n <= 0x2F)
                a = 0x4000;
            else
                a -= (n - 0x30) * 0xC00;
        } else
            a = -0x4000;
        mtx_push();
        mtx_load(g->mtx[0][1]);
        mtx_turn_y(0x4000);
        mtx_turn_x(0x4000);
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_translate(0.0f, 0.17f, -0.22f);
        mtx_turn_x(b);
        mtx_turn_y(a);
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(c);
        mtx_pop();
    }
}

/* An older form of EMI's bear: body and head as one model, with the head turned in four ways, by the
   frame of motion 0x942 (KUMA_LASER). Nothing calls it. */
void draw_emi_bear_old(void)
{
    unsigned char i, idx = 0;

    if (g->in_film == 0) {
        if (g->mot_num == 0x942) {
            for (i = 0; i < 7; i++) {
                if (emi_bear_shapes[i].frame <= g->mot_coma) {
                    idx = i;
                    i = 7;
                }
            }
        }
        g->chest_model = (g->armor_flag & 4) ? emi_bear_shapes[idx].bare : emi_bear_shapes[idx].model;
        mtx_push();
        mtx_load(g->mtx[0][1]);
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}

/* HONEY's chest without the upper armour, in the shape that chest_step has found. */
void draw_honey_chest(void)
{
    if (g->armor_flag & 4) {
        mtx_push();
        mtx_load(g->mtx[0][1]);
        if (!(debug_switches & 0x4000000))
            chest_step();
        g->chest_model = honey_chest_models[g->chest_shape];
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}

/* GRACE's chest without the upper armour, in the shape that chest_step has found. */
void draw_grace_chest(void)
{
    if (g->armor_flag & 4) {
        mtx_push();
        mtx_load(g->mtx[0][1]);
        if (!(debug_switches & 0x4000000))
            chest_step();
        g->chest_model = grace_chest_models[g->chest_shape];
        model_set_texture_offset(0, g->no * 8, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}

/* JANE's chest without the upper armour, in the shape that chest_step has found. */
void draw_jane_chest(void)
{
    if (g->armor_flag & 4) {
        mtx_push();
        mtx_load(g->mtx[0][1]);
        if (!(debug_switches & 0x4000000))
            chest_step();
        g->chest_model = jane_chest_models[g->chest_shape];
        model_set_texture_offset(0, (signed char)g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}

/* The shape of the chest follows the ups and downs of the body. */
void chest_step(void)
{
    if (g->old_gpos.y - g->gpos.y > 0.001) {
        if (g->chest_shape != 0)
            g->chest_shape--;
    } else if (g->old_gpos.y - g->gpos.y < -0.001) {
        if (g->chest_shape != 16)
            g->chest_shape++;
    }
}

/* Draws what a fighter wears or holds besides the armour: guitar, skateboard, bicycle. */
void player_draw_worn(void)
{
    PartModel *p, *first;
    short v;

    first = p = &g->worn[0];
    if (p == (PartModel *)-1)
        return;
    mtx_push();
    for (;;) {
        if (g->weapon_flag & 1) {
            if (g->weapon_flag & 0x20)
                v = p->moving;
            else
                v = p->held;
        } else
            v = p->worn;
        if (v < 0)
            break;
        draw_worn(first, p);
        p++;
    }
    mtx_pop();
}

/* Draws one of the models a fighter wears or holds, and its shadow. */
void draw_worn(PartModel *a, PartModel *b)
{
    Vec3 v;
    int n;

    if (g->weapon_flag & 1) {
        if (b->hand == 1)
            mtx_load(g->weapon_mtx1);
        else
            mtx_load(g->weapon_mtx2);
        if (b->on_first != 0)
            mtx_translate(b->x, b->y, b->z);
        if (g->chara == 7 && (g->flag & 0x2000000))
            mtx_translate(0.0f, 0.0f, 0.22f);
        mtx_turn_z(b->held_zang);
        mtx_turn_y(b->held_yang);
        mtx_turn_x(b->held_xang);
        mtx_store(scratch_mtx);
        model_set_texture_offset(0, g->no * 8, -1);
        if (g->weapon_flag & 0x20)
            pmg_draw_model(b->moving);
        else
            pmg_draw_model(b->held);
        if (cur_stage->shadows != 0) {
            mtx_load(g->shadow_mtx[0]);
            mtx_mul(scratch_mtx);
            mtx_get_pos(&v);
            if (ground_height(v.x, v.z) < 0.0 || g->beside_ring != 0) {
                mtx_load(g->shadow_mtx[1]);
                mtx_mul(scratch_mtx);
            }
            if (g->weapon_flag & 0x20)
                n = b->moving_shadow;
            else
                n = b->held_shadow;
            if (n > 0)
                pmg_draw_model(n);
        }
    } else if (b->bone >= 0) {
        float (*m)[12] = g->mtx[0];

        mtx_load(m[b->bone]);
        if (b->on_first != 0) {
            mtx_translate(a->x, a->y, a->z);
            mtx_turn_z(a->zang);
            mtx_turn_y(a->yang);
            mtx_turn_x(a->xang);
        }
        mtx_translate(b->x, b->y, b->z);
        mtx_turn_z(b->zang);
        mtx_turn_y(b->yang);
        mtx_turn_x(b->xang);
        mtx_store(scratch_mtx);
        model_set_texture_offset(0, g->no * 8, -1);
        pmg_draw_model(b->worn);
        if (cur_stage->shadows != 0) {
            mtx_load(g->shadow_mtx[0]);
            mtx_mul(scratch_mtx);
            mtx_get_pos(&v);
            if (ground_height(v.x, v.z) < 0.0 || g->beside_ring != 0) {
                mtx_load(g->shadow_mtx[1]);
                mtx_mul(scratch_mtx);
            }
            n = b->worn_shadow;
            if (n > 0)
                pmg_draw_model(n);
        }
    }
}

/* The pedals of CHARLIE's bike, its third part, turn with the line from one foot to the other while
   the bike has a motion of its own. The first test, r14 != -0x5E45, is the address of worn compared
   with -1. */
void player_turn_pedals(void)
{
    float *a = g->mtx[0][17];
    float *b = g->mtx[0][22];
    PartModel *s = &g->worn;

    if (s != (PartModel *)-1 && (g->weapon_flag & 0x20))
        s[2].held_yang = 0x8000 - atan2_angle(a[10] - b[10], a[11] - b[11]);
}

/* The wheels turn forward or back, by tire_flag. */
void player_turn_wheels(void)
{
    PartModel *s = &g->worn;

    turn_wheel(&s[3].held_yang, g->tire_flag & 0xF);
    turn_wheel(&s[4].held_yang, (g->tire_flag >> 5) & 0xF);
}

short wheel_speed = 2048;

/* Turns one wheel: bits 1 forward, 2 back, 4 slow, 8 fast. */
void turn_wheel(unsigned short *p, int flags)
{
    short v = wheel_speed;

    if (flags & 8)
        v = v << 1;
    else if (flags & 4)
        v = v >> 1;
    if (flags & 1)
        *p += v;
    if (flags & 2)
        *p -= v;
}
