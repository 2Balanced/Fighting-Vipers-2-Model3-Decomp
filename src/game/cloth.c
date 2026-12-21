/* FUNC 0x5756C 0x213C */
/* RODATA 0xB0EA8 */
/* DATA 0x2765C4 */

/* Cloth and ribbons that swing */

#include "stage.h"
#include "task.h"
#include "cloth.h"
#include "player.h"
#include "vec.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* One weather (wind_settings in src/asm/stage.s). */
typedef struct {
    float air_reg;                      /* 0x0 */
    float cycle, bias, ratio;           /* 0x4 */
    float cycle2, bias2, ratio2;        /* 0x10 */
    unsigned short xang, yang;          /* 0x1C */
} WindSettings;                         /* 0x20 */

extern signed char stage_no;
extern Area western_breakables[], ac_carrier_breakables[], hangar_obstacles[], museum_obstacles[];
extern Area store_breakables[], hangar_breakables[], room_00_obstacles[], museum_breakables[];
extern AreaList obstacle_lists[], breakable_lists[];
extern float cloth_memory[2][4][0x2000], stage_gravity, cloth_more_stiffness, cloth_more_damping;
extern float cloth_more_weight, cloth_more_reach, cloth_forces[], cloth_speeds[];
extern unsigned char country;
extern int win_streak, *replay_ptr, debug_switches, *player0_ptr, player1_ptr;
extern short emi_texture_steps[];
extern Wind *osage_ptr;
extern Task *cloth0_ptr;
extern WindSettings wind_settings[];
extern Swing bahn_cloth[], emi_cloth_0[], emi_cloth_1[], emi_cloth_2[], grace_cloth[], honey_cloth_0[];
extern Swing honey_cloth_1[], raxel_cloth_0[], raxel_cloth_1[], raxel_cloth_2[], tokio_cloth_0[];
extern Swing tokio_cloth_1[];
extern RamObject cloth_objects[2][16];

extern int find_area(int, Area *, float, float);
extern float *ramobj_load();
extern void mtx_identity(void);
extern void mtx_pop(void);
extern void ramobj_add();
extern float ground_height(float, float);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern float rsqrt_fast(float);
extern void pmg_draw_node_matrix();
extern void model_set_texture_offset();
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern int pmg_draw_model();
extern void mtx_rot_z_back(int);
extern void mtx_rot_x_back(int);
extern void mtx_load(float *);
extern void mtx_point_to(Vec3 *, float, float, float);
extern void mtx_push(void);
extern void mtx_store(float *);
extern void mtx_unpoint_to(Vec3 *);

void cloth0_step(void);
void cloth1_step(void);
void player_draw_sanman_cloth(Player *);
void cloth_reset(Player *, RamObject *, Swing *);
int cloth_out_of_body(Player *, float, float, float, Solid *, Vec3 *);
int push_out_of_capsule(Shape *, Vec3 *, float, float, float, float, float);
void cloth_clear(Player *info, RamObject *data);
void cloth_step(Player *p, RamObject *s, Swing *c);
void draw_cloth_shapes(char *arg);
void draw_shape_ball(Shape *s);
void draw_shape_cylinder_x(Shape *s);
void draw_shape_cylinder_y(Shape *s);
void draw_shape_cylinder_z(Shape *s);
float keep_within(float *out, float x, float y, float z, float cx, float cy, float cz, float r);
void player_load_cloth(Player *p);
void player_move_cloth(Player *p);
int push_out_of_ball(Shape *s, Vec3 *v);
int push_out_of_cylinder_x(Shape *a, Vec3 *b);
int push_out_of_cylinder_y(Shape *a, Vec3 *b);
int push_out_of_cylinder_z(Shape *a, Vec3 *b);

/* The names of the shapes, which nothing uses. */
char *cloth_shape_names[] = {"ball", "xy", "yz", "xz"};

/* The task "cloth0", first call: the cloth of the first fighter. */
void cloth0(void)
{
    player_load_cloth(player0_ptr);
    cur->routine = cloth0_step;
}

/* The task "cloth1", first call: the cloth of the second fighter. */
void cloth1(void)
{
    player_load_cloth(player1_ptr);
    cur->routine = cloth1_step;
}

/* Sets up the cloth of a fighter, for those who wear some. */
void player_load_cloth(Player *p)
{
    signed char no;
    int i, j;
    float *s, *d, *b;
    float (*m)[12];

    cur->flag |= 0x80000000;
    no = p->no;
    switch (p->chara) {
    case 1:
        ramobj_load(&cloth_objects[no][0], 0x4FB, cloth_memory[no][0]);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][0], bahn_cloth);
        ramobj_load(&cloth_objects[no][1], 0x14B1, cloth_memory[no][2]);
        cloth_objects[no][1].points = cloth_objects[no][0].points;
        break;
    case 2:
        ramobj_load(&cloth_objects[no][0], 0x502, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x503, cloth_memory[no][1]);
        ramobj_load(&cloth_objects[no][2], 0x504, cloth_memory[no][2]);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][0], raxel_cloth_0);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][1], raxel_cloth_1);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][2], raxel_cloth_2);
        break;
    case 11:
        b = ramobj_load(&cloth_objects[no][0], 0x50D, cloth_memory[no][0]);
        b = ramobj_load(&cloth_objects[no][1], 0x510, b);
        b = ramobj_load(&cloth_objects[no][2], 0x511, b);
        b = ramobj_load(&cloth_objects[no][3], 0x506, b);
        b = ramobj_load(&cloth_objects[no][4], 0x50A, b);
        b = ramobj_load(&cloth_objects[no][5], 0x509, b);
        b = ramobj_load(&cloth_objects[no][6], 0x508, b);
        b = ramobj_load(&cloth_objects[no][7], 0x50B, b);
        ramobj_load(&cloth_objects[no][8], 0x507, b);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][0], emi_cloth_0);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][1], emi_cloth_1);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][2], emi_cloth_2);
        j = country == 0 ? 0x2D : 0x1B;
        for (i = 3; i < 9; i++) {
            cloth_objects[no][i].kind = 3;
            cloth_objects[no][i].tex_size = j;
            cloth_objects[no][i].tex_x = 0;
            cloth_objects[no][i].tex_y = 0;
        }
        break;
    case 3:
        ramobj_load(&cloth_objects[no][0], 0x56C, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x5AC, cloth_memory[no][2]);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][0], tokio_cloth_0);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][1], tokio_cloth_1);
        break;
    case 0:
        ramobj_load(&cloth_objects[no][0], 0x512, cloth_memory[no][0]);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][0], grace_cloth);
        break;
    case 6:
        if ((p->armor_flag & 8) && win_streak > 0x1D) {
            for (i = 0; i < 3; i++)
                cloth_objects[no][i].size = 0;
        } else {
        ramobj_load(&cloth_objects[no][0], 0x525, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x14AD, cloth_memory[no][2]);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][0], honey_cloth_0);
        ((void (*)(Player *, RamObject *, void *))cloth_clear)(p, &cloth_objects[no][1], honey_cloth_1);
        }
        break;
    case 4:
        b = ramobj_load(&cloth_objects[no][0], 0x4F8, cloth_memory[no][0]);
        ramobj_load(&cloth_objects[no][1], 0x43A, b);
        for (i = 0; i < 2; i++) {
            s = cloth_objects[no][i].source;
            d = cloth_objects[no][i].points;
            cloth_objects[no][i].kind = 2;
            for (j = 0; j < cloth_objects[no][i].count * 3; j++)
                *d++ = *s++;
        }
        break;
    }
    m = p->mtx[0];
    mtx_push();
    mtx_identity();
    for (i = 0; i < 24; i++)
        mtx_store(m[i]);
    mtx_pop();
}

/* Empties one piece of cloth. */
void cloth_clear(Player *info, RamObject *data)
{
    float *a, *b, *s, *d;
    int val = info->no;
    int i;

    a = cloth_speeds + val * 4096;
    b = cloth_forces + val * 4096;
    s = data->source;
    d = data->points;
    for (i = 0; i < data->count * 3; i++) {
        *a++ = 0;
        *b++ = 0;
        *d++ = *s++;
    }
}

/* One frame of the task "cloth0". */
void cloth0_step(void)
{
    if ((*replay_ptr | *player0_ptr) & 1)
        player_move_cloth(player0_ptr);
}

/* One frame of the task "cloth1". */
void cloth1_step(void)
{
    int *p = player1_ptr;

    if ((*replay_ptr | *p) & 1)
        player_move_cloth(p);
}

/* Moves all the cloth of a fighter. */
void player_move_cloth(Player *p)
{
    signed char no = p->no;
    RamObject *c;
    short t;

    switch (p->chara) {
    case 1:
        cloth_step(p, &cloth_objects[no][0], bahn_cloth);
        ramobj_add(&cloth_objects[no][1]);
        break;
    case 2:
        cloth_step(p, &cloth_objects[no][0], raxel_cloth_0);
        cloth_step(p, &cloth_objects[no][1], raxel_cloth_1);
        cloth_step(p, &cloth_objects[no][2], raxel_cloth_2);
        break;
    case 11:
        cloth_step(p, &cloth_objects[no][1], emi_cloth_1);
        cloth_step(p, &cloth_objects[no][2], emi_cloth_2);
        if (!(p->armor_flag & 4)) {
            cloth_step(p, &cloth_objects[no][0], emi_cloth_0);
            ramobj_add(&cloth_objects[no][3]);
            ramobj_add(&cloth_objects[no][4]);
            ramobj_add(&cloth_objects[no][5]);
            ramobj_add(&cloth_objects[no][6]);
        }
        if (!(p->armor_flag & 8)) {
            ramobj_add(&cloth_objects[no][7]);
            ramobj_add(&cloth_objects[no][8]);
        }
        c = cloth_objects[no];
        c[3].tex_x += 8;
        c[4].tex_x -= 8;
        t = c[4].tex_time++;
        c[5].tex_x = emi_texture_steps[(t >> 3) & 7];
        c[6].tex_x = emi_texture_steps[(t >> 1) & 7];
        c[7].tex_x = emi_texture_steps[(t >> 2) & 7];
        c[8].tex_x = emi_texture_steps[t & 7];
        break;
    case 3:
        cloth_step(p, &cloth_objects[no][0], tokio_cloth_0);
        cloth_step(p, &cloth_objects[no][1], tokio_cloth_1);
        break;
    case 0:
        if (p->armor_flag & 4)
            cloth_step(p, &cloth_objects[no][0], grace_cloth);
        break;
    case 6:
        if (cloth_objects[no][0].size != 0) {
            cloth_step(p, &cloth_objects[no][0], honey_cloth_0);
            cloth_step(p, &cloth_objects[no][1], honey_cloth_1);
        }
        break;
    case 4:
        if (!(p->armor_flag & 4))
            player_draw_sanman_cloth(p);
        break;
    }
}

/* Moves one piece: the top row hangs on a bone, the other points fall, pull at each other and stay
   out of the body. */
void cloth_step(Player *p, RamObject *s, Swing *c)
{
    Vec3 v;
    int i, j, n, m;
    float rest, damp, stiff, grav, lim, ground;
    float x, y, z, wx, wy, wz, t;
    float *len, *nrm, *force, *next;
    float *src, *d, *vel, *prev, *row;
    signed char no;
    float (*mt)[12];
    int hit;

    if (cur->flag < 0 && (debug_switches & 0x4000000)) {
        ramobj_add(s);
        return;
    }
    if (s->size == 0)
        return;
    if ((p->flag & ~p->old_flag & 0x1000000) || (cur->flag & 4))
        cloth_reset(p, s, c);
    no = p->no;
    len = s->neighbours->lengths;
    nrm = s->neighbours->normals;
    ground = ground_height(p->pos.x, p->pos.z);
    stiff = c->stiffness;
    damp = c->damping;
    grav = c->weight;
    lim = c->reach;
    stiff += cloth_more_stiffness;
    damp += cloth_more_damping;
    grav += cloth_more_weight;
    lim += cloth_more_reach;
    mtx_push();
    mt = p->mtx[0];
    mtx_load(mt[c->bone]);
    vel = ((float (*)[0x1000])&cloth_speeds)[no];
    force = ((float (*)[0x1000])&cloth_forces)[no];
    n = s->columns;
    m = s->rows;
    src = s->source;
    d = s->points;
    prev = d;
    for (i = 0; i < n; i++) {
        mtx_point_to(d, src[0], src[1], src[2]);
        src += 3;
        d += 3;
        vel += 3;
        force += 3;
    }
    next = force + n * 3;
    for (i = 1; i < m; i++) {
        row = d;
        for (j = 0; j < n; j++) {
            x = d[0] - prev[0];
            y = d[1] - prev[1];
            z = d[2] - prev[2];
            t = (float)__builtin_fabs(y) * rsqrt_fast(x * x + y * y + z * z);
            rest = *len++;
            wx = osage_ptr->wind.x * t;
            wy = osage_ptr->wind.y * t;
            wz = osage_ptr->wind.z * t;
            *force++ = stage_gravity * x * t / rest;
            *force++ = stage_gravity * y * t / rest;
            *force++ = stage_gravity * z * t / rest;
            x = d[0] + vel[0];
            y = d[1] + vel[1] - stage_gravity;
            z = d[2] + vel[2];
            mtx_vec_to(&v, *nrm++ * stiff, *nrm++ * stiff, *nrm++ * stiff);
            x += v.x;
            y += v.y;
            z += v.z;
            y -= grav;
            if (i != m - 1) {
                x += *next++;
                y += *next++;
                z += *next++;
            }
            x += wx;
            y += wy;
            z += wz;
            if (j != n - 1) {
                keep_within(&v, x, y, z, d[3], d[4], d[5], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            } else if (c->ring != 0) {
                keep_within(&v, x, y, z, row[0], row[1], row[2], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            }
            if (j != 0) {
                keep_within(&v, x, y, z, d[-3], d[-2], d[-1], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            } else if (c->ring != 0) {
                keep_within(&v, x, y, z, d[(n - 1) * 3], d[(n - 1) * 3 + 1], d[(n - 1) * 3 + 2], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            }
            keep_within(&v, x, y, z, prev[0], prev[1], prev[2], rest);
            x = v.x;
            y = v.y;
            z = v.z;
            cloth_out_of_body(p, x, y, z, c->solids, &v);
            x = v.x;
            y = v.y;
            z = v.z;
            hit = 0;
            if (y < ground) {
                y = ground;
                hit = 1;
            }
            if (hit == 0) {
                vel[0] = (x - d[0]) * damp;
                vel[1] = (y - d[1]) * damp;
                vel[2] = (z - d[2]) * damp;
            } else {
                vel[0] = 0;
                vel[1] = (y - d[1]) * damp;
                vel[2] = 0;
            }
            d[0] = x;
            d[1] = y;
            d[2] = z;
            prev += 3;
            d += 3;
            vel += 3;
        }
    }
    ramobj_add(s);
    mtx_pop();
}

/* Puts a piece back into the shape it starts with. */
void cloth_reset(Player *w, RamObject *s, Swing *c)
{
    Vec3 *p, *d;
    int i, j, m, n;
    float (*mt)[12];
    Vec3 v;                        /* unused: it only sizes the frame (0x40) */

    mtx_push();
    mt = w->mtx[0];
    mtx_load(mt[c->bone]);
    m = s->rows;
    p = s->source;
    d = s->points;
    n = s->columns;
    for (i = 0; i < m; i++) {
        for (j = 0; j < n; j++) {
            mtx_point_to(d, p->x, p->y, p->z);
            p++;
            d++;
        }
    }
    mtx_pop();
    ((struct { unsigned int w0; } *)cur)->w0 &= ~4;
}

/* Moves a point towards another until they are at most r apart. */
float keep_within(float *out, float x, float y, float z,
              float cx, float cy, float cz, float r)
{
    float dx = x - cx;
    float dy = y - cy;
    float dz = z - cz;
    float d = dx * dx + dy * dy + dz * dz;

    if (d > r * r) {
        d = r * rsqrt_fast(d);
        x = d * dx + cx;
        y = d * dy + cy;
        z = d * dz + cz;
    }
    out[0] = x;
    out[1] = y;
    out[2] = z;
    return d;
}

/* Moves a point of the cloth out of the shapes that stand for the body. */
int cloth_out_of_body(Player *p, float x, float y, float z, Solid *s, Vec3 *v)
{
    int n = 0;
    float (*m)[12];

    v->x = x;
    v->y = y;
    v->z = z;
    mtx_push();
    m = p->mtx[0];
    for (; s->kind != 4; s++) {
        mtx_load(m[s->bone]);
        switch (s->kind) {
        case 0:
            n += ((int (*)(float, float, float, void *, Vec3 *))push_out_of_ball)(v->x, v->y, v->z,
                &s->shape, v);
            break;
        case 1:
            n += ((int (*)(float, float, float, void *, Vec3 *))push_out_of_cylinder_z)(v->x, v->y, v->z,
                &s->shape, v);
            break;
        case 2:
            n += ((int (*)(float, float, float, void *, Vec3 *))push_out_of_cylinder_x)(v->x, v->y, v->z,
                &s->shape, v);
            break;
        case 3:
            n += ((int (*)(float, float, float, void *, Vec3 *))push_out_of_cylinder_y)(v->x, v->y, v->z,
                &s->shape, v);
            break;
        }
    }
    mtx_pop();
    return n;
}

/* Moves a point out of a ball. Returns whether it was inside. */
int push_out_of_ball(Shape *s, Vec3 *v)
{
    float x, y, z, dx, dy, dz, d2, r, k;
    int hit;
    Vec3 unused;                    /* only its place in the frame is left */

    mtx_unpoint_to(v);
    x = v->x;
    y = v->y;
    z = v->z;
    dx = x - s->x;
    dy = y - s->y;
    dz = z - s->z;
    d2 = dx * dx + dy * dy + dz * dz;
    r = s->r;
    hit = 0;
    if (d2 < r * r) {
        k = r * rsqrt_fast(d2);
        hit = 1;
        x = s->x + dx * k;
        y = s->y + dy * k;
        z = s->z + dz * k;
    }
    mtx_point_to(v, x, y, z);
    return hit;
}

/* Moves a point out of a cylinder along z. */
int push_out_of_cylinder_z(Shape *a, Vec3 *b)
{
    int n;

    mtx_unpoint_to(b);
    n = push_out_of_capsule(a, b, b->x, b->y, b->z, a->x, a->y);
    mtx_point_to(b, b->x, b->y, b->z);
    return n;
}

/* Moves a point out of a cylinder along x. */
int push_out_of_cylinder_x(Shape *a, Vec3 *b)
{
    int n;

    mtx_unpoint_to(b);
    n = push_out_of_capsule(a, b, b->y, b->z, b->x, a->y, a->z);
    mtx_point_to(b, b->z, b->x, b->y);
    return n;
}

/* Moves a point out of a cylinder along y. */
int push_out_of_cylinder_y(Shape *a, Vec3 *b)
{
    int result;

    mtx_unpoint_to(b);
    result = push_out_of_capsule(a, b, b->x, b->z, b->y, a->x, a->z);
    mtx_point_to(b, b->x, b->z, b->y);
    return result;
}

/* Moves a point out of a cylinder with round ends. */
int push_out_of_capsule(Shape *p, Vec3 *out, float x, float y, float z, float a, float b)
{
    float dx, dy, dz;
    float r = p->r;
    float hi = p->to;
    float lo = p->from;
    float d, k;
    int hit = 0;

    dx = x - a;
    dy = y - b;
    if (z < lo) {
        dz = z - lo;
        d = dx * dx + dy * dy + dz * dz;
        if (d < r * r) {
            k = r * rsqrt_fast(d);
            x = a + dx * k;
            y = b + dy * k;
            z = lo + dz * k;
            hit = 1;
        }
    } else if (hi < z) {
        dz = z - hi;
        d = dx * dx + dy * dy + dz * dz;
        if (d < r * r) {
            k = r * rsqrt_fast(d);
            x = a + dx * k;
            y = b + dy * k;
            z = hi + dz * k;
            hit = 1;
        }
    } else {
        d = dx * dx + dy * dy;
        if (d < r * r) {
            k = r * rsqrt_fast(d);
            x = a + dx * k;
            y = b + dy * k;
            hit = 1;
        }
    }
    out->x = x;
    out->y = y;
    out->z = z;
    return hit;
}

/* Draws the cloth of a fighter. */
void player_draw_cloth(void)
{
    signed char no;
    int i;

    mtx_push();
    mtx_identity();
    no = g->no;
    switch (g->chara) {
    case 1:
        if (cloth_objects[no][0].size != 0) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][1]);
        }
        break;
    case 2:
        if (cloth_objects[no][0].size != 0) {
            for (i = 0; i < 3; i++) {
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][i]);
            }
        }
        break;
    case 11:
        if (cloth_objects[no][0].size != 0) {
            for (i = 1; i < 3; i++) {
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][i]);
            }
        }
        if (!(g->armor_flag & 4)) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            mtx_load(g->mtx[0][10]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][3]);
            mtx_load(g->mtx[0][6]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][4]);
            mtx_load(g->mtx[0][11]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][5]);
            mtx_load(g->mtx[0][7]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][6]);
        }
        if (!(g->armor_flag & 8)) {
            mtx_load(g->mtx[0][21]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][7]);
            mtx_load(g->mtx[0][16]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][8]);
        }
        break;
    case 3:
        if (cloth_objects[no][0].size != 0) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][1]);
        }
        break;
    case 0:
        if (g->armor_flag & 4) {
            if (cloth_objects[no][0].size != 0)
                model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
        }
        break;
    case 6:
        if (cloth_objects[no][0].size != 0) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            if (!(g->armor_flag & 8)) {
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][1]);
            }
        }
        break;
    case 4:
        if (!(g->armor_flag & 4)) {
            for (i = 0; i < 2; i++) {
                mtx_load(cloth_objects[no][i].mtx);
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][i]);
            }
        }
        break;
    }
    if (cloth0_ptr->flag & 0x40000000)
        draw_cloth_shapes(g);
    mtx_pop();
}

/* SANMAN's two pieces, which follow two bones. */
void player_draw_sanman_cloth(Player *o)
{
    int i = o->no * 0xA00;
    char *q;
    char *p;

    mtx_push();
    mtx_load((char *)o + 0x63C8);
    mtx_store(((char *)&cloth_objects) + 0x58 + i);
    ramobj_add(((char *)&cloth_objects) + o->no * 0xA00);
    mtx_load((char *)o + 0x6368);
    q = ((char *)&cloth_objects) + 0xA0;
    p = q + i;
    mtx_store(p + 0x58);
    ramobj_add(q + o->no * 0xA00);
    mtx_pop();
}

/* Sets the wind block from entry i of a table. The entry is indexed again for each field: with a pointer to
   it the index would be computed first. */
void set_wind(int i)
{
    WindSettings *t = wind_settings;
    Wind *d = osage_ptr;

    d->air_reg = t[i & 0xFF].air_reg;
    d->cycle = t[i & 0xFF].cycle;
    d->bias = t[i & 0xFF].bias;
    d->ratio = t[i & 0xFF].ratio;
    d->cycle2 = t[i & 0xFF].cycle2;
    d->bias2 = t[i & 0xFF].bias2;
    d->ratio2 = t[i & 0xFF].ratio2;
    d->xang = t[i & 0xFF].xang;
    d->yang = t[i & 0xFF].yang;
}

/* Debugging: the shapes drawn on the fighter's chest, a ball (kind 0) and cylinders along Z, X and
   Y (1 to 3); kind 4 ends the list. */
Solid cloth_test_shapes[] = {
    {0, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {0, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {1, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {2, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {3, 1, {0, 0, 0, 0, -1.0, 1.0}},
    {4},
};

/* Cloth and ribbons that swing

   For each piece the model, the bone it hangs on, whether it closes to a ring, how stiff it is,
   how much of its speed it keeps, its extra weight, and the farthest two points next to each
   other can be apart. Then the parts of the body it cannot go through: 0 a ball (bone, middle,
   radius), 1 to 3 a cylinder along z, x or y (bone, middle, radius, from, to); 4 ends the list. */

/* What BAHN's cloth cannot go through. */
Solid bahn_cloth_solids[] = {
    {0, 13, 0.35, 0.2, 0, 0.33},
    {2, 1, 0, 0, 0, 0.25, 0, 0.4},
    {4},
};

/* BAHN. */
Swing bahn_cloth[] = {
    {1275, 13, 0, 0.023, 0.8, 0.008, 0.24, bahn_cloth_solids},
};

/* What RAXEL's first piece cannot go through. */
Solid raxel_cloth_0_solids[] = {
    {0, 3, 0, 0, -0.04, 0.11},
    {4},
};

/* RAXEL, three pieces. */
Swing raxel_cloth_0[] = {
    {1282, 3, 0, 0.015, 0.7, 0, 0.24, raxel_cloth_0_solids},
};

Swing raxel_cloth_1[] = {
    {1283, 3, 0, 0.015, 0.7, 0, 0.24, raxel_cloth_0_solids},
};

Swing raxel_cloth_2[] = {
    {1284, 3, 0, 0.015, 0.7, 0, 0.24, raxel_cloth_0_solids},
};

/* What TOKIO's first piece cannot go through. */
Solid tokio_cloth_0_solids[] = {
    {2, 1, -0.18, 0, 0, 0.13, -0.15, 1.0},
    {0, 13, 0.12, 0.01, 0, 0.18},
    {0, 13, 0.11, 0.01, -0.08, 0.12},
    {0, 13, 0.11, 0.01, 0.08, 0.12},
    {4},
};

/* TOKIO, with the upper armour or without. */
Swing tokio_cloth_0[] = {
    {1388, 12, 0, 0.021, 0.75, 0.011, 0.1, tokio_cloth_0_solids},
};

/* What TOKIO's second piece would not go through: tokio_cloth_1 points to cloth_test_shapes
   instead. */
Solid tokio_cloth_1_solids[] = {
    {1, 1, 0.14, 0, 0.16, 0, -0.15, 0.15},
    {4},
};

Swing tokio_cloth_1[] = {
    {1452, 3, 0, 0.02, 1.0, 0, 0.1, cloth_test_shapes},
};

/* What EMI's first piece cannot go through. */
Solid emi_cloth_0_solids[] = {
    {0, 13, 0.11, -0.05, 0, 0.18},
    {2, 20, 0, 0, 0, 0.095, -0.4, 0.4},
    {2, 15, 0, 0, 0, 0.095, -0.4, 0.4},
    {4},
};

/* EMI, three pieces. */
Swing emi_cloth_0[] = {
    {1293, 13, 0, 0.004, 1.0, 0, 0.1, emi_cloth_0_solids},
};

/* What the second piece cannot go through. */
Solid emi_cloth_1_solids[] = {
    {2, 20, 0, 0, 0, 0.09, -0.4, 0.4},
    {4},
};

/* What the third piece cannot go through. */
Solid emi_cloth_2_solids[] = {
    {2, 15, 0, 0, 0, 0.09, -0.4, 0.4},
    {4},
};

Swing emi_cloth_1[] = {
    {1296, 13, 0, 0.005, 1.0, 0, 0.045, emi_cloth_1_solids},
};

Swing emi_cloth_2[] = {
    {1297, 13, 0, 0.005, 1.0, 0, 0.045, emi_cloth_2_solids},
};

/* What GRACE's ribbon cannot go through. */
Solid grace_cloth_solids[] = {
    {0, 1, 0.23, 0, 0, 0.15},
    {4},
};

/* GRACE, once the upper armour is lost. */
Swing grace_cloth[] = {
    {1298, 3, 0, 0.04, 0.7, 0, 0.24, grace_cloth_solids},
};

/* What HONEY's first piece cannot go through. */
Solid honey_cloth_0_solids[] = {
    {0, 13, 0.2, -0.03, 0, 0.17},
    {2, 13, 0, 0.03, 0, 0.1},
    {2, 20, 0, 0, 0, 0.14, 0, 0.4},
    {2, 15, 0, 0, 0, 0.14, 0, 0.4},
    {4},
};

/* HONEY, two pieces. */
Swing honey_cloth_0[] = {
    {1317, 13, 1, 0.06, 0.7, 0, 0.3, honey_cloth_0_solids},
};

/* What the second piece cannot go through. */
Solid honey_cloth_1_solids[] = {
    {0, 13, 0.25, -0.08, 0, 0.28},
    {2, 20, 0, 0, 0, 0.13, 0, 0.4},
    {2, 15, 0, 0, 0, 0.13, 0, 0.4},
    {4},
};

Swing honey_cloth_1[] = {
    {5293, 13, 0, 0.02, 0.7, 0, 0.14, honey_cloth_1_solids},
};

float cloth_more_stiffness = 0;

float cloth_more_damping = 0;

float cloth_more_weight = 0;

float cloth_more_reach = 0;

/* Eight steps of 512. The textures of EMI's four last pieces move through them, each at a speed of its
   own. */
short emi_texture_steps[] = {0, 512, 1024, 1536, 2048, 2560, 3072, 3584, 0, 0};

/* Shows the shapes that stand for the body of a fighter. */
void draw_cloth_shapes(char *arg)
{
    char *base = arg + 0x6338;
    Solid *r;

    mtx_push();
    for (r = cloth_test_shapes; r->kind != 4; r++) {
        mtx_load(base + r->bone * 0x30);
        switch (r->kind) {
        case 0: draw_shape_ball(&r->shape); break;
        case 1: draw_shape_cylinder_z(&r->shape); break;
        case 2: draw_shape_cylinder_x(&r->shape); break;
        case 3: draw_shape_cylinder_y(&r->shape); break;
        }
    }
    mtx_pop();
}

/* Draws the ball that stands for a part of the body. */
void draw_shape_ball(Shape *s)
{
    ((void (*)(Shape *))mtx_push)(s);
    mtx_translate(s->x, s->y, s->z);
    mtx_scale(s->r, s->r, s->r);
    pmg_draw_model(0x12D5);
    mtx_pop();
}

/* Draws the cylinder along x that stands for a part of the body. */
void draw_shape_cylinder_x(Shape *s)
{
    float v[4];

    v[3] = s->to - s->from;
    ((void (*)(float))mtx_push)(v[3]);
    mtx_translate(s->from, s->y, s->z);
    mtx_scale(v[3], s->r, s->r);
    mtx_rot_z_back(0x4000);
    pmg_draw_model(0x12d6);
    mtx_pop();
}

/* Draws the cylinder along y that stands for a part of the body. */
void draw_shape_cylinder_y(Shape *s)
{
    float diff;

    diff = s->to - s->from;
    mtx_push();
    mtx_translate(s->x, s->from, s->z);
    mtx_scale(s->r, diff, s->r);
    pmg_draw_model(0x12d6);
    mtx_pop();
}

/* Draws the cylinder along z that stands for a part of the body. */
void draw_shape_cylinder_z(Shape *s)
{
    float v = s->to - s->from;

    mtx_push();
    mtx_translate(s->x, s->y, s->from);
    mtx_scale(s->r, s->r, v);
    mtx_rot_x_back(-0x4000);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
