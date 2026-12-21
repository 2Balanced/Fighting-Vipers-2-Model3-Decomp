/* FUNC 0x50DBC 0x49BC */
/* RODATA 0xA2390 */
/* DATA 0x274D14 */

/* Motions: the angles and matrices of the skeletons */

#include "player.h"
#include "skeleton.h"
#include "moves.h"
#include "coli.h"
#include "task.h"
#include "stopwatch.h"

#define SWAP(bit) \
    t = (f & bit) ? -*a : *a; \
    *a = (f & bit) ? -*b : *b; \
    *b = t;

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef float Mtx[4][3];

typedef float Mat[12];

typedef struct {
    short s0;
    short s2;                      /* 0x2 */
} Out;

extern Player player0_work[], player1_work[], *player0_ptr, *player1_ptr;
extern int mtx_stack_top, check_timer1[], main_mode_mask, sub_mode_mask, debug_switches;
extern int mirror_angle_pairs[], mirror_place_pairs[], tex_send_flag, lzss_retry, lzss_running, lzss_miss;
extern int dma_miss, dma_vwait, *key_pool_used;
extern short heli_tail_rotor, heli_main_rotor;
extern Object *moving_objects[], moving_object_0[], moving_object_1[], moving_object_2[];
extern Object moving_object_3[], moving_object_4[], moving_object_5[], moving_object_6[];
extern Object moving_object_7[];
extern char player_nodes_1[], player_nodes_2[], weapon_nodes_1[], weapon_nodes_2[], blend_test_a[];
extern char blend_test_b[], blend_test_out[], tokio_joints[];
extern struct Node moving_nodes_0[], moving_nodes_1[], moving_nodes_2[], moving_nodes_3[];
extern struct Node moving_nodes_4[], moving_nodes_5[], moving_nodes_6[], moving_nodes_7[];
extern MotionData CROM_MOTIONS[];
extern unsigned char board_switches, sko_state, half_frame_poses, smooth_off, before_coma;
extern unsigned char after_coma_default, smooth_wait, smooth_paused, *unpack_kinds;
extern Vec3 scratch_vec;
extern float sink_speed_back, *unpack_values;
extern Coli *coli_ptr;
extern Key *key_pool;
extern Node *moving_object_nodes[];
extern unsigned short *unpack_bones, *unpack_counts, unpack_frames, *unpack_times;

extern void mtx_pop(void);
extern void mtx_identity_rot(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_get_pos(float *);
extern void mtx_rot_x(int);
extern void mtx_rot_y(int);
extern void mtx_rot_z(int);
extern short asin_angle(float);
extern short atan2_angle(float, float);
extern float rsqrt_fast(float);
extern float sqrt_fast(float);
extern int stopwatch1_read();
extern int stopwatch1_start();
extern void players_stance_names(void);
extern void player_turn_pedals(void);
extern void player_turn_wheels(void);
extern void copy_word_block(void *, void *, int);
extern void rotate_2d_to_scratch(float, float, int);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern int vec_clear();
extern float curve_value(Key *p, int n, float x);
extern void mtx_mul(Mtx);
extern void mtx_push(void);
extern void mtx_store(float *);
extern void mtx_turn_x(short);
extern void mtx_turn_y(short);
extern void mtx_turn_z(short);

void mtx_turn_z_rad(float);
void mtx_turn_y_rad(float);
void mtx_turn_x_rad(float);
void mtx_point_into(float *);
void mtx_turn_to(float *);
void mtx_get_angles(short *);
void bone_move_turn(Node *, float);
void bone_turn(Node *, float);
float vec_length(float *);
void two_bone_angle(int, float *, float *, float, float, float);
void mtx_turn_z_sc(float, float);
void fade_settings_init(void);
void motion_unpack_keys(int, int, int, MotionData *);
int fade_from_pose(int);
void weapon_unpack_motion(void);
void fade_to_step(void);
void fade_from_step(void);
void weapon_make_pose(void);
int fade_to_stance(int, int);
void foot_give_way(Vec3 *, int, unsigned char *);
void curve_unpack(int *, Key **, int);
void key_unpack(int n, Key *v);
void blend_pose(Player *, float);
short smooth_angle(unsigned short, unsigned short);
short half_angle(short);
void player_clear_give_way(void);
void blend_matrix(float *out, float *a, float *b, float t, float dx, float dz);
void make_stance(short a, char *b);
void make_stance_mirrored(int a, int b);
void motion_unpack_bones(int base, int n, Node *p);
void skeleton_mirror(Node *n);
void skeleton_split_hips(Node *n);
void weapon_mirror(Node *o);

/* Names of the 32 parts of a fighter

   These are the parts that are drawn, each with a model of its own; the skeleton has more bones
   than that. After the names player_works, the records of the two players. */

char *part_names[] = {
    "MUNE_1", "MUNE_2", "KAO", "KATA_R_1", "KATA_R_2", "UDE_R_1", "UDE_R_2", "TE_R",
    "KATA_L_1", "KATA_L_2", "UDE_L_1", "UDE_L_2", "TE_L", "KOSI", "MOMO_R_1", "MOMO_R_2",
    "MOMO_R_3", "HIZA_R_1", "HIZA_R_2", "ASI_R", "TOE_R", "MOMO_L_1", "MOMO_L_2", "MOMO_L_3",
    "HIZA_L_1", "HIZA_L_2", "ASI_L", "TOE_L", "BUKI_R", "BUKI2_R", "BUKI_L", "BUKI2_L",
};

Player *player_works[] = {player0_work, player1_work};

/* Works out the angles of all bones at time t of the motion; arms and legs follow from where the
   hands and feet are. */
void skeleton_animate(Node *n, Joint *j, float t)
{
    float v[3];
    float m[12];
    float s, c;
    Joint *q;
    Node *k;
    int save;

    mtx_push();
    save = mtx_stack_top;
    bone_move_turn(n, t);
    n = n->child[0];
    mtx_push();
    bone_move_turn(n, t);
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    k = n->child[0];
    v[0] = curve_value(k->keys[0], k->nKeys[0], t) + g->mune.x;
    v[1] = curve_value(k->keys[1], k->nKeys[1], t) + g->mune.y;
    v[2] = curve_value(k->keys[2], k->nKeys[2], t) + g->mune.z;
    mtx_point_into(v);
    mtx_push();
    mtx_identity();
    mtx_turn_to(v);
    mtx_get_angles(&n->xang);
    mtx_store(m);
    mtx_pop();
    mtx_mul(m);
    q = &j[4];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    q = &j[5];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    q = &j[6];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    q = &j[7];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z_rad(q->ang.z);
    mtx_turn_y_rad(q->ang.y);
    mtx_turn_x_rad(q->ang.x);
    n = n->child[0];
    mtx_push();
    k = n->child[0];
    v[0] = curve_value(k->keys[0], k->nKeys[0], t) + g->kao.x + g->mune.x;
    v[1] = curve_value(k->keys[1], k->nKeys[1], t) + g->kao.y + g->mune.y;
    v[2] = curve_value(k->keys[2], k->nKeys[2], t) + g->kao.z + g->mune.z;
    mtx_point_into(v);
    mtx_push();
    mtx_identity();
    mtx_turn_to(v);
    mtx_get_angles(&n->xang);
    mtx_store(m);
    mtx_pop();
    mtx_mul(m);
    n = n->child[1];
    bone_turn(n, t);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[11];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    q = &j[12];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    k = n->child[0]->child[0];
    v[0] = curve_value(k->keys[0], k->nKeys[0], t) + g->te_l.x + g->mune.x;
    v[1] = curve_value(k->keys[1], k->nKeys[1], t) + g->te_l.y + g->mune.y;
    v[2] = curve_value(k->keys[2], k->nKeys[2], t) + g->te_l.z + g->mune.z;
    mtx_point_into(v);
    mtx_push();
    mtx_identity();
    mtx_turn_to(v);
    two_bone_angle(0, &s, &c, j[14].pos.x, vec_length(v), j[15].pos.x);
    mtx_turn_z_sc(s, c);
    mtx_get_angles(&n->xang);
    mtx_store(m);
    mtx_pop();
    mtx_mul(m);
    q = &j[14];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_push();
    mtx_identity();
    two_bone_angle(1, &s, &c, j[14].pos.x, j[15].pos.x, vec_length(v));
    mtx_turn_z_sc(s, -c);
    mtx_get_angles(&n->xang);
    mtx_pop();
    mtx_turn_z_sc(s, -c);
    q = &j[15];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    q = &j[18];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_move_turn(n, t);
    q = &j[19];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[22];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z_rad(q->ang.z);
    mtx_turn_y_rad(q->ang.y);
    n = n->child[0];
    mtx_push();
    mtx_turn_z_rad(q->ang.z);
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[26];
    n = n->child[2];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    q = &j[27];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    k = n->child[0]->child[0];
    v[0] = curve_value(k->keys[0], k->nKeys[0], t) + g->te_r.x + g->mune.x;
    v[1] = curve_value(k->keys[1], k->nKeys[1], t) + g->te_r.y + g->mune.y;
    v[2] = curve_value(k->keys[2], k->nKeys[2], t) + g->te_r.z + g->mune.z;
    mtx_point_into(v);
    mtx_push();
    mtx_identity();
    mtx_turn_to(v);
    two_bone_angle(0, &s, &c, j[29].pos.x, vec_length(v), j[30].pos.x);
    mtx_turn_z_sc(s, c);
    mtx_get_angles(&n->xang);
    mtx_store(m);
    mtx_pop();
    mtx_mul(m);
    q = &j[29];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_push();
    mtx_identity();
    two_bone_angle(1, &s, &c, j[29].pos.x, j[30].pos.x, vec_length(v));
    mtx_turn_z_sc(s, -c);
    mtx_get_angles(&n->xang);
    mtx_pop();
    mtx_turn_z_sc(s, -c);
    q = &j[30];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    q = &j[33];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_move_turn(n, t);
    q = &j[34];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[37];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z_rad(q->ang.z);
    mtx_turn_y_rad(q->ang.y);
    n = n->child[0];
    mtx_push();
    mtx_turn_z_rad(j[38].ang.z);
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_push();
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    mtx_turn_z_rad(j[43].ang.z);
    q = &j[44];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    q = &j[45];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    q = &j[46];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    k = n->child[0]->child[0];
    v[0] = curve_value(k->keys[0], k->nKeys[0], t) + g->asi_l.x;
    v[1] = curve_value(k->keys[1], k->nKeys[1], t) + g->asi_l.y;
    v[2] = curve_value(k->keys[2], k->nKeys[2], t) + g->asi_l.z;
    mtx_point_into(v);
    mtx_push();
    mtx_identity();
    mtx_turn_to(v);
    two_bone_angle(1, &s, &c, j[48].pos.x, vec_length(v), j[49].pos.x);
    mtx_turn_z_sc(s, c);
    mtx_get_angles(&n->xang);
    mtx_store(m);
    mtx_pop();
    mtx_mul(m);
    q = &j[48];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_push();
    mtx_identity();
    two_bone_angle(0, &s, &c, j[48].pos.x, j[49].pos.x, vec_length(v));
    mtx_turn_z_sc(s, -c);
    mtx_get_angles(&n->xang);
    mtx_pop();
    mtx_turn_z_sc(s, -c);
    q = &j[49];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_identity_rot();
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    q = &j[51];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[54];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    q = &j[55];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    n = n->child[0];
    mtx_push();
    k = n->child[0]->child[0];
    v[0] = curve_value(k->keys[0], k->nKeys[0], t) + g->asi_r.x;
    v[1] = curve_value(k->keys[1], k->nKeys[1], t) + g->asi_r.y;
    v[2] = curve_value(k->keys[2], k->nKeys[2], t) + g->asi_r.z;
    mtx_point_into(v);
    mtx_push();
    mtx_identity();
    mtx_turn_to(v);
    two_bone_angle(1, &s, &c, j[57].pos.x, vec_length(v), j[58].pos.x);
    mtx_turn_z_sc(s, c);
    mtx_get_angles(&n->xang);
    mtx_store(m);
    mtx_pop();
    mtx_mul(m);
    q = &j[57];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_push();
    mtx_identity();
    two_bone_angle(0, &s, &c, j[57].pos.x, j[58].pos.x, vec_length(v));
    mtx_turn_z_sc(s, -c);
    mtx_get_angles(&n->xang);
    mtx_pop();
    mtx_turn_z_sc(s, -c);
    q = &j[58];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_identity_rot();
    n = n->child[0];
    mtx_push();
    bone_turn(n, t);
    q = &j[60];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_turn(n, t);
    mtx_stack_top = save;
    mtx_pop();
}

/* Works out the angles of the weapon's two bones at time f of its motion. */
void weapon_animate(Node *s1, Joint *s2, float f)
{
    Joint *v;

    mtx_push();
    v = &s2[33];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    bone_move_turn(s1, f);
    s1 = s1->child[0];
    v = &s2[34];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    bone_turn(s1, f);
    mtx_pop();
}

/* Works out the angles of a helicopter's four bones (c_heri, y_roter, z_roter, c_serch): the two
   rotors turn with heli_main_rotor and heli_tail_rotor, the others move by the curves of the
   motion. */
void object_animate(Node *n, Joint *j, float t)
{
    Joint *q;

    mtx_push();
    bone_move_turn(n, t);
    mtx_store(n->mtx);
    mtx_push();
    q = &j[1];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_y(n->yang = heli_main_rotor);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    mtx_push();
    q = &j[2];
    n = n->child[1];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang = heli_tail_rotor);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    mtx_push();
    q = &j[3];
    n = n->child[2];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    bone_move_turn(n, t);
    mtx_store(n->mtx);
    mtx_pop();
    mtx_pop();
}

/* Takes a bone's three angles from its curves at time t and turns the matrix by them. */
void bone_turn(Node *k, float t)
{
    int v;

    v = curve_value(k->keys[5], k->nKeys[5], t) * 10430.378851790503;
    k->zang = v;
    mtx_turn_z(v);
    v = curve_value(k->keys[4], k->nKeys[4], t) * 10430.378851790503;
    k->yang = v;
    mtx_turn_y(v);
    v = curve_value(k->keys[3], k->nKeys[3], t) * 10430.378851790503;
    k->xang = v;
    mtx_turn_x(v);
}

/* Takes a bone's place and its three angles from its curves at time t and moves and turns the
   matrix. */
void bone_move_turn(Node *k, float t)
{
    float a, b, c;
    int v;

    a = curve_value(k->keys[0], k->nKeys[0], t);
    k->pos.x = a;
    b = curve_value(k->keys[1], k->nKeys[1], t);
    k->pos.y = b;
    c = curve_value(k->keys[2], k->nKeys[2], t);
    k->pos.z = c;
    mtx_translate(a, b, c);

    v = curve_value(k->keys[5], k->nKeys[5], t) * 10430.378851790503;
    k->zang = v;
    mtx_turn_z(v);

    v = curve_value(k->keys[4], k->nKeys[4], t) * 10430.378851790503;
    k->yang = v;
    mtx_turn_y(v);

    v = curve_value(k->keys[3], k->nKeys[3], t) * 10430.378851790503;
    k->xang = v;
    mtx_turn_x(v);
}

/* Makes the matrices of all bones from their angles. */
void skeleton_matrices(Node *n, Joint *j)
{
    float v[3];
    Joint *q;

    mtx_push();
    mtx_translate(n->pos.x, n->pos.y, n->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_translate(n->pos.x, n->pos.y, n->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    q = &j[4];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    q = &j[5];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[6];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[7];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z_rad(q->ang.z);
    mtx_turn_y_rad(q->ang.y);
    mtx_turn_x_rad(q->ang.x);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[1];
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[11];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[12];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    q = &j[14];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_get_pos(v);
    mtx_turn_z(n->zang);
    q = &j[15];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[18];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_translate(n->pos.x, n->pos.y, n->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[19];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[22];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z_rad(q->ang.z);
    mtx_turn_y_rad(q->ang.y);
    n = n->child[0];
    mtx_push();
    mtx_turn_z_rad(j[23].ang.z);
    mtx_point_into(v);
    mtx_turn_to(v);
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[26];
    n = n->child[2];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[27];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    q = &j[29];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_get_pos(v);
    mtx_turn_z(n->zang);
    q = &j[30];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[33];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_translate(n->pos.x, n->pos.y, n->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[34];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[37];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z_rad(q->ang.z);
    mtx_turn_y_rad(q->ang.y);
    n = n->child[0];
    mtx_push();
    mtx_turn_z_rad(j[38].ang.z);
    mtx_point_into(v);
    mtx_turn_to(v);
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z_rad(j[43].ang.z);
    q = &j[44];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    q = &j[45];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[46];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    q = &j[48];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    q = &j[49];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_identity_rot();
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[51];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    q = &j[54];
    n = n->child[1];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[55];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    q = &j[57];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    q = &j[58];
    n = n->child[0];
    mtx_push();
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_identity_rot();
    n = n->child[0];
    mtx_push();
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    q = &j[60];
    n = n->child[0];
    mtx_translate(q->pos.x, q->pos.y, q->pos.z);
    mtx_turn_z(n->zang);
    mtx_turn_y(n->yang);
    mtx_turn_x(n->xang);
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    mtx_pop();
    n = n->parent;
    n = n->child[1];
    mtx_store(n->mtx);
    mtx_pop();
    mtx_pop();
    mtx_pop();
    mtx_pop();
}

/* Makes the matrices of the two bones of a weapon. */
void weapon_matrices(Node *node, Joint *s2)
{
    Joint *v;

    mtx_push();
    v = &s2[33];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    mtx_translate(node->pos.x, node->pos.y, node->pos.z);
    mtx_turn_z(node->zang);
    mtx_turn_y(node->yang);
    mtx_turn_x(node->xang);
    mtx_store((int)node->mtx);
    v = &s2[34];
    node = node->child[0];
    mtx_translate(v->pos.x, v->pos.y, v->pos.z);
    mtx_turn_z(node->zang);
    mtx_turn_y(node->yang);
    mtx_turn_x(node->xang);
    mtx_store((int)node->mtx);
    mtx_pop();
}

void *player_node_lists[] = {player_nodes_1, player_nodes_2};

void *weapon_node_lists[] = {weapon_nodes_1, weapon_nodes_2};

/* Tells both fighters and the eight moving objects where their skeletons are. */
void skeletons_set_tables(void)
{
    int i;
    Player *o;

    for (i = 0; i < 2; i++) {
        o = player_works[i];
        o->nodes = player_node_lists[i];
        o->weapon_nodes = weapon_node_lists[i];
    }
    for (i = 0; i < 8; i++)
        moving_objects[i]->nodes = moving_object_nodes[i];
    fade_settings_init();
}

/* Notes in this bone and in all below it which bone each of them hangs on. */
void skeleton_set_parents(Node *node, Node *parent)
{
    int i;

    node->parent = parent;
    for (i = 0; i < node->count; i++)
        skeleton_set_parents(node->child[i], node);
}

/* Tells every bone where its matrix goes: set n of the fighter's 28 matrices. */
void skeleton_set_matrices(Node *p, int n)
{
    p->mtx = 0;
    p[1].mtx = g->mtx[n][0];
    p[2].mtx = 0;
    p[3].mtx = 0;
    p[4].mtx = 0;
    p[5].mtx = g->mtx[n][1];
    p[6].mtx = g->mtx[n][2];
    p[7].mtx = 0;
    p[8].mtx = 0;
    p[9].mtx = 0;
    p[10].mtx = g->mtx[n][3];
    p[11].mtx = g->mtx[n][8];
    p[12].mtx = 0;
    p[13].mtx = 0;
    p[14].mtx = 0;
    p[15].mtx = 0;
    p[16].mtx = 0;
    p[17].mtx = g->mtx[n][11];
    p[18].mtx = g->mtx[n][26];
    p[19].mtx = g->mtx[n][27];
    p[20].mtx = g->mtx[n][10];
    p[21].mtx = 0;
    p[22].mtx = 0;
    p[23].mtx = 0;
    p[24].mtx = 0;
    p[25].mtx = g->mtx[n][9];
    p[26].mtx = g->mtx[n][4];
    p[27].mtx = 0;
    p[28].mtx = 0;
    p[29].mtx = 0;
    p[30].mtx = 0;
    p[31].mtx = 0;
    p[32].mtx = g->mtx[n][7];
    p[33].mtx = g->mtx[n][24];
    p[34].mtx = g->mtx[n][25];
    p[35].mtx = g->mtx[n][6];
    p[36].mtx = 0;
    p[37].mtx = 0;
    p[38].mtx = 0;
    p[39].mtx = 0;
    p[40].mtx = g->mtx[n][5];
    p[41].mtx = g->mtx[n][12];
    p[42].mtx = 0;
    p[43].mtx = 0;
    p[44].mtx = 0;
    p[45].mtx = g->mtx[n][19];
    p[46].mtx = 0;
    p[47].mtx = 0;
    p[48].mtx = 0;
    p[49].mtx = 0;
    p[50].mtx = g->mtx[n][22];
    p[51].mtx = g->mtx[n][23];
    p[52].mtx = g->mtx[n][21];
    p[53].mtx = g->mtx[n][20];
    p[54].mtx = g->mtx[n][14];
    p[55].mtx = 0;
    p[56].mtx = 0;
    p[57].mtx = 0;
    p[58].mtx = 0;
    p[59].mtx = g->mtx[n][17];
    p[60].mtx = g->mtx[n][18];
    p[61].mtx = g->mtx[n][16];
    p[62].mtx = g->mtx[n][15];
    p[63].mtx = g->mtx[n][13];
}

/* Tells the weapon's two bones where their matrices go. */
void weapon_set_matrices(Node *o, int n)
{
    o[0].mtx = g->mtx[n][24];
    o[1].mtx = g->mtx[n][25];
}

/* Tells the four bones of a moving object where their matrices go. */
void object_set_matrices(Object *o)
{
    Node *n = o->nodes;

    n[0].mtx = o->mtx[0];
    n[1].mtx = o->mtx[1];
    n[2].mtx = o->mtx[2];
    n[3].mtx = o->mtx[3];
}

int player_key_places[] = {0x317E74, 0x32025C};

/* Objects that move by a motion, like the fighters

   Eight of them, each with the first bone of its skeleton. They belong to the attract mode and
   to the stages GREAT_BM and AC_CARRIER; adv_demo.c says what they are and how they move. */

/* The eight objects. */
Object *moving_objects[] = {moving_object_0, moving_object_1, moving_object_2, moving_object_3,
    moving_object_4,
    moving_object_5, moving_object_6, moving_object_7};

/* The first bone of each. */
Node *moving_object_nodes[] = {moving_nodes_0, moving_nodes_1, moving_nodes_2, moving_nodes_3, moving_nodes_4,
    moving_nodes_5, moving_nodes_6, moving_nodes_7};

/* Tells both fighters where the keys of their motion are unpacked to. */
void keys_set_fighters(void)
{
    int i;

    for (i = 0; i < 2; i++) {
        Player *o = player_works[i];
        o->keys = player_key_places[i];
        o->keys_used = 0;
    }
}

/* Takes keys from a pool; returns the first. */
Key *keys_take(int count)
{
    int n = *key_pool_used;
    Key *e = key_pool + n;

    *key_pool_used = n + count;
    return e;
}

int moving_object_key_places[] = {
    0x32FCD4, 0x33934C, 0x331948, 0x337A4C, 0x32E144, 0x33332C, 0x328334, 0x32C844, 0x40040000,
};

/* Bones of the middle for a mirrored motion

   A motion can be played as its mirror image. Bones in the middle of the body stay and only
   turn the other way: the number of the bone and how its three angles change (0 as it is, 1
   negative, 2 half a turn minus the angle, 3 zero). */

/* The bone, then how each of its three angles changes. A 0 ends the list. */
int mirror_bones[] = {
    0, 0, 1, 1,
    1, 0, 1, 1,
    2, 1, 2, 1,
    3, 0, 1, 0,
    5, 1, 1, 0,
    6, 0, 1, 0,
    8, 0, 0, 2,
    10, 1, 0, 0,
    42, 1, 2, 1,
    0,
};

/* Tells the eight moving objects where the keys of their motion are unpacked to. */
void keys_set_objects(void)
{
    int i;
    Object *t;

    for (i = 0; i < 8; i++) {
        t = moving_objects[i];
        t->keys = moving_object_key_places[i];
        t->used = 0;
    }
}

/* Makes m the identity. */
void mtx_set_identity(float *m)
{
    m[8] = 1.0f;
    m[4] = 1.0f;
    m[0] = 1.0f;
    m[11] = 0.0f;
    m[10] = 0.0f;
    m[9] = 0.0f;
    m[7] = 0.0f;
    m[6] = 0.0f;
    m[5] = 0.0f;
    m[3] = 0.0f;
    m[2] = 0.0f;
    m[1] = 0.0f;
}

/* Rotation about X by the angle with sine s and cosine c. Nothing calls it. */
void mtx_turn_x_sc(float s, float c)
{
    Mtx m;

    mtx_set_identity(m);
    m[1][1] = m[2][2] = c;
    m[1][2] = s;
    m[2][1] = -s;
    mtx_mul(m);
}

/* Rotation about Y by the angle with sine s and cosine c. */
void mtx_turn_y_sc(float s, float c)
{
    Mtx m;

    mtx_set_identity(m);
    m[0][0] = m[2][2] = c;
    m[0][2] = -s;
    m[2][0] = s;
    mtx_mul(m);
}

/* Rotation about Z by the angle with sine s and cosine c. */
void mtx_turn_z_sc(float s, float c)
{
    Mtx m;

    mtx_set_identity(m);
    m[0][0] = m[1][1] = c;
    m[0][1] = s;
    m[1][0] = -s;
    mtx_mul(m);
}

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void mtx_turn_x_rad(float a)
{
    mtx_rot_x(a * (32768.0 / 3.1415925f));
}

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void mtx_turn_y_rad(float a)
{
    mtx_rot_y(a * (32768.0 / 3.1415925f));
}

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void mtx_turn_z_rad(float a)
{
    mtx_rot_z(a * (32768.0 / 3.1415925f));
}

/* Works out the three angles of the matrix in use. */
void mtx_get_angles(short *out)
{
    register float f20 asm("fr20");
    register float f21 asm("fr21");
    register float f22 asm("fr22");
    register float f24 asm("fr24");
    register float f25 asm("fr25");
    register float f27 asm("fr27");
    register float f28 asm("fr28");

    if ((float)__builtin_fabs(f22) >= 0.9999998807907104) {
        out[0] = 0;
        out[1] = asin_angle(-f22);
        if (-f22 > 0.0)
            out[2] = atan2_angle(f24, f27);
        else
            out[2] = -atan2_angle(f24, f27);
    } else {
        out[0] = atan2_angle(f28, f25);
        out[1] = asin_angle(-f22);
        out[2] = atan2_angle(f20, f21);
    }
}

/* Turns the matrix so that its x axis points to v. */
void mtx_turn_to(float *v)
{
    float x, y, z, s, e, t;

    y = v[1];
    x = v[0];
    s = x * x + y * y;
    z = v[2];
    e = rsqrt_fast(s);
    mtx_turn_z_sc(y * e, x * e);
    t = rsqrt_fast(z * z + s);
    e *= s;
    mtx_turn_y_sc(-z * t, e * t);
}

/* The cosine and sine of the angle between two bones of length a and b whose ends are c apart. */
void two_bone_angle(int p, float *q, float *r, float a, float b, float c)
{
    float t;

    t = (a * a + b * b - c * c) / (a * b * 2.0);
    if (t > 1.0)
        t = 1.0f;
    else if (t < -1.0)
        t = -1.0f;
    *r = t;
    if (!p)
        *q = -sqrt_fast(1.0 - t * t);
    else
        *q = sqrt_fast(1.0 - t * t);
}

/* Turns a point into the coordinates of the matrix in use. The numbers in the asm are those of
   registers: 32 + n = fn. */
void mtx_point_into(float *v)
{
    register float m00 asm("52"), m01 asm("53"), m02 asm("54");
    register float m10 asm("55"), m11 asm("56"), m12 asm("57");
    register float m20 asm("58"), m21 asm("59"), m22 asm("60");
    register float tx asm("61"), ty asm("62"), tz asm("63");
    float x, y, z;

    x = v[0] - tx;
    y = v[1] - ty;
    z = v[2] - tz;
    v[0] = m00 * x + m01 * y + m02 * z;
    v[1] = m10 * x + m11 * y + m12 * z;
    v[2] = m20 * x + m21 * y + m22 * z;
}

/* The length of a vector. */
float vec_length(float *v)
{
    return sqrt_fast(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]);
}

/* The length of the vector (x, y, z). Nothing calls it. */
float vec_length_xyz(float x, float y, float z)
{
    return sqrt_fast(x * x + y * y + z * z);
}

/* Unpacks the keys of motion n for all bones. */
void motion_unpack(int n)
{
    g->keys_used = 0;
    STOPWATCH1_LAP(&check_timer1[10]);
    STOPWATCH1_LAP(&check_timer1[11]);
    {
        /* named through a local pointer here, so the table address is
           built at the point of use and the -1 stays in the index */
        MotionData *e = CROM_MOTIONS;

        motion_unpack_keys(0, 0x40, (int)g->nodes, &e[n - 1]);
    }
    STOPWATCH1_LAP(&check_timer1[12]);
}

/* Gets everything ready for the fighter's new motion: fading over from the last pose, then the
   keys. */
void player_start_motion(void)
{
    g->flag = fade_from_pose(g->flag & ~0x20);
    key_pool_used = &g->keys_used;
    key_pool = (int)g->keys;
    players_stance_names();
    motion_unpack(g->mot_num);
    if (g->weapon_flag & 0x20)
        weapon_unpack_motion();
}

/* Works out the fighter's pose for this frame: bones, mirror image, fading from the last motion and
   into the next, and the 28 matrices. */
void player_make_pose(void)
{
    int f = g->flag;
    int m, q, i;
    float dt, t, x, y, z;
    Mat *a, *c;

    mtx_push();
    t = g->mot_comaf;
    dt = g->mot_coma == 1 ? 0.0f : -0.5f;
    if (!(f & 0x60)) {
        if (!(g->mot_kind & 0x400000) || (g->asi_l.z == 0.0 && g->asi_r.z == 0.0) || (g->te_l.z == 0.0 && g->te_r.z == 0.0)) {
            short a = g->motd_leng;
            short b = g->mot_coma;
            short c = g->motd_follow2;
            short lim = b + 8;

            if (a < lim || b > c) {
                int n = g->motd_kind;
                int k = 0;

                if (a < lim)
                    g->after_coma = after_coma_default;
                else
                    g->after_coma = a - b;
                if (((f & 0x2000000) && !(n & 0x400)) || (!(f & 0x2000000) && (n & 0x400)))
                    k = 1;
                f = fade_to_stance(f, k);
            }
        }
    }
    if (g->mot_kind2 & 0x8000000)
        q = (int)g->joints;
    else
        q = (int)tokio_joints;
    m = g->mot_kind;
    if (!(board_switches & 1)) {
        if (((main_mode_mask & 0x3000000) && !(sub_mode_mask & 0x2000)) ||
            ((main_mode_mask & 0x30000000) && (sub_mode_mask & 0x200000)) || (main_mode_mask & 0xC00)) {
            if (!(f & 0x2000000)) {
                foot_give_way(&g->asi_l, 0x7F0, &g->asi_l_wait);
                foot_give_way(&g->asi_r, 0x3F800, &g->asi_r_wait);
            } else {
                foot_give_way(&g->asi_r, 0x7F0, &g->asi_r_wait);
                foot_give_way(&g->asi_l, 0x3F800, &g->asi_l_wait);
            }
        }
    }
    skeleton_set_matrices((int)g->nodes, 0);
    skeleton_animate((int)g->nodes, q, t * (1.0 / 30.0));
    if (!(board_switches & 1)) {
        if (!(m & 0xA0837000) &&
            ((main_mode_mask & 0xC00) || ((main_mode_mask & 0x3000000) && (sub_mode_mask & 0x780000))))
            f |= 0x400;
        else
            f &= ~0x400;
        skeleton_split_hips((int)g->nodes);
    }
    if (f & 0x2000000)
        skeleton_mirror((int)g->nodes);
    skeleton_matrices((int)g->nodes, (int)g->joints);
    player_turn_pedals();
    player_turn_wheels();
    if ((sko_state != 0 && (main_mode_mask & 0x3000000) && (sub_mode_mask & 0x20000)) ||
        (g->mot_kind & 0x10000) || smooth_off != 0 || (board_switches & 0x10))
        f &= ~0x60;
    if (!(debug_switches & 0x4000000) && (f & 0x20) &&
        (!(main_mode_mask & 0x3000000) || !(sub_mode_mask & 0x18000)))
        fade_to_step();
    if (half_frame_poses != 0 || (f & 0x60)) {
        skeleton_set_matrices((int)g->nodes, 1);
        skeleton_animate((int)g->nodes, q, (t + dt) * (1.0 / 30.0));
        if (f & 0x2000000)
            skeleton_mirror((int)g->nodes);
        skeleton_matrices((int)g->nodes, (int)g->joints);
    } else
        copy_word_block(g->mtx[1], g->mtx[0], 0x150);
    mtx_identity();
    x = g->pos.x;
    y = g->pos.y;
    z = g->pos.z;
    if (f & 0x20000000) {
        float h = g->mtx[0][0][10];

        rotate_2d_to_scratch(g->mtx[0][0][9], g->mtx[0][0][11], (unsigned short)g->yang);
        x -= scratch_vec.x;
        y -= h;
        z -= scratch_vec.y;
    }
    mtx_translate(x, y, z);
    mtx_turn_y(-(unsigned short)g->yang);
    for (i = 0, a = g->mtx[0], c = g->mtx[1]; i < 28; i++, a++, c++) {
        mtx_push();
        mtx_mul(*a);
        mtx_store(*a);
        if (!(f & 0x60)) {
            mtx_pop();
            mtx_push();
            mtx_mul(*c);
        }
        mtx_store(*c);
        mtx_pop();
    }
    mtx_pop();
    g->gpos.x = g->mtx[0][0][9];
    g->gpos.y = g->mtx[0][0][10];
    g->gpos.z = g->mtx[0][0][11];
    if (g->weapon_flag & 0x20)
        weapon_make_pose();
    if (!(debug_switches & 0x4000000)) {
        if (f & 0x40) {
            fade_from_step();
            g->fade_from += 1.0 / before_coma;
            if (g->fade_from >= 1.01)
                f &= ~0x40;
        }
        if (f & 0x20) {
            g->fade_to += 1.0 / g->after_coma;
            if (g->fade_to >= 1.01)
                f &= ~0x20;
        }
        if (smooth_wait != 0)
            smooth_wait--;
    }
    g->flag = f;
}

/* Unpacks the keys for the weapon's two bones. The table is named through a local pointer: with the
   array itself the compiler folds the -1 into its address. */
void weapon_unpack_motion(void)
{
    MotionData *e = CROM_MOTIONS;

    motion_unpack_keys(0x21, 2, (int)g->weapon_nodes, &e[g->weapon_motion - 1]);
}

/* Works out the pose of the weapon. */
void weapon_make_pose(void)
{
    float t, d;
    int f;
    int i;
    float (*a)[12];
    float (*b)[12];

    mtx_push();
    d = 0;
    f = g->flag;
    t = g->mot_comaf;
    if (g->mot_coma != 1)
        d = -0.5f;
    weapon_set_matrices(g->weapon_nodes, 1);
    weapon_animate(g->weapon_nodes, g->joints, (t + d) * (1.0 / 30.0));
    if (f & 0x2000000)
        weapon_mirror(g->weapon_nodes);
    weapon_matrices(g->weapon_nodes, g->joints);
    weapon_set_matrices(g->weapon_nodes, 0);
    weapon_animate(g->weapon_nodes, g->joints, t * (1.0 / 30.0));
    if (f & 0x2000000)
        weapon_mirror(g->weapon_nodes);
    weapon_matrices(g->weapon_nodes, g->joints);
    mtx_identity();
    mtx_translate(g->pos.x, g->pos.y, g->pos.z);
    mtx_turn_y(-(unsigned short)g->yang);
    a = &g->mtx[0][24];
    b = &g->mtx[1][24];
    for (i = 0; i < 2; i++, a++, b++) {
        mtx_push();
        mtx_mul(*a);
        mtx_store(*a);
        mtx_pop();
        mtx_push();
        mtx_mul(*b);
        mtx_store(*b);
        mtx_pop();
    }
    mtx_pop();
}

/* Unpacks the keys of motion n for a moving object. */
void object_unpack_motion(Object *o, unsigned short n)
{
    MotionData *e;

    o->used = 0;
    key_pool_used = &o->used;
    key_pool = (int)o->keys;
    e = CROM_MOTIONS;
    motion_unpack_keys(0, 4, (int)o->nodes, &e[n - 1]);
}

/* Works out the pose of a moving object. */
void object_make_pose(Object *p)
{
    float f;

    mtx_push();
    object_set_matrices(p);
    f = p->frame;
    object_animate((int)p->nodes, (int)p->joints, f * 0.03333333333333333);
    mtx_pop();
}

/* Where the body is at time v of the motion, seen from the fighter's place. */
void motion_get_origin(Node *o, int mode, float v)
{
    register float a asm("61"), b asm("62"), c asm("63");

    mtx_push();
    bone_move_turn(o, v);
    o = o->child[0];
    mtx_push();
    bone_move_turn(o, v);
    if (g->flag & 0x2000000)
        g->mot_origin.x = -a;
    else
        g->mot_origin.x = a;
    g->mot_origin.y = b;
    g->mot_origin.z = c;
    mtx_pop();
    mtx_pop();
}

/* Nothing, and nothing calls it or points to it; so the next two. The three lie between
   motion_get_origin and motion_unpack_keys.
   An empty function between two of one subject was most likely a hook of that subject whose body
   was compiled out. */
void empty_after_motion_get_origin(void)
{
}

void empty_after_motion_get_origin_2(void)
{
}

void empty_after_motion_get_origin_3(void)
{
}

/* Unpacks the keys of b bones from number a on. */
void motion_unpack_keys(int a, int b, int c, MotionData *s)
{
    unsigned short v = *(unsigned short *)s->length;

    unpack_bones = (int)s->bones;
    unpack_counts = (int)s->counts;
    unpack_times = (int)s->times;
    unpack_kinds = (int)s->kinds;
    unpack_values = (int)s->values;
    unpack_frames = v;
    motion_unpack_bones(a, b, c);
}

/* Builds n bones from their description; base is the number of the first. */
void skeleton_build(int base, int n, Node *nodes, Joint *src)
{
    Node *p = nodes;
    int i, j, zero = 0;

    for (i = 0; i < n; i++, p++, src++) {
        p->name = (int)src->name;
        p->level = src->level;
        p->flag = src->flag;
        p->foot = src->foot;
        p->rest_ang.x = src->ang.x;
        p->rest_ang.y = src->ang.y;
        p->rest_ang.z = src->ang.z;
        p->rest_pos.x = src->pos.x;
        p->rest_pos.y = src->pos.y;
        p->rest_pos.z = src->pos.z;
        p->nKeys[0] = zero;
        p->nKeys[1] = zero;
        p->nKeys[2] = zero;
        p->nKeys[3] = zero;
        p->nKeys[4] = zero;
        p->nKeys[5] = zero;
        p->no = i + base;
        p->count = src->count;
        for (j = 0; j < p->count; j++)
            p->child[j] = &nodes[src->list[j] - base];
    }
}

/* Goes through the bones and unpacks the six curves of each that has any. */
void motion_unpack_bones(int base, int n, Node *p)
{
    int i, f;

    for (i = 0; i < n; i++, p++) {
        if (*unpack_bones == i + base) {
            f = unpack_bones[1];
            unpack_bones += 2;
            curve_unpack(&p->nKeys[0], &p->keys[0], f & 0x100);
            curve_unpack(&p->nKeys[1], &p->keys[1], f & 0x80);
            curve_unpack(&p->nKeys[2], &p->keys[2], f & 0x40);
            curve_unpack(&p->nKeys[3], &p->keys[3], f & 0x20);
            curve_unpack(&p->nKeys[4], &p->keys[4], f & 0x10);
            curve_unpack(&p->nKeys[5], &p->keys[5], f & 8);
        } else {
            p->keys[0] = 0;
            p->keys[1] = 0;
            p->keys[2] = 0;
            p->keys[3] = 0;
            p->keys[4] = 0;
            p->keys[5] = 0;
        }
    }
}

/* Unpacks one curve: which values each key has, then its times. */
void curve_unpack(int *cnt, Key **out, int on)
{
    int kind[400];
    int i, n, m;
    int *p;
    Key *v;

    if (on != 0) {
        int k, a, b;

        n = *unpack_counts++;
        m = n + 2;
        *cnt = m;
        *out = keys_take(m);
        p = kind;
        v = *out;
        if (m > 400) {
            while (1)
                ;
        }
        k = *cnt >> 2;
        if (*cnt & 3)
            k++;
        for (a = 0; a < k; a++) {
            unsigned char c = *unpack_kinds++;

            for (b = 3; b >= 0; b--) {
                *p++ = c >> 6;
                c <<= 2;
            }
        }
        v->t = 0;
        p = kind;
        key_unpack(*p, v);
        p++;
        v++;
        for (i = 0; i < n; i++, p++, v++) {
            v->t = *unpack_times++ * (1.0 / 30.0);
            key_unpack(*p, v);
        }
        v->t = (unpack_frames - 1) * (1.0 / 30.0);
        key_unpack(*p, v);
    } else {
        *out = 0;
    }
}

/* Reads the numbers of one key: none, the value, one slope for both sides and the value, or both
   slopes and the value. */
void key_unpack(int n, Key *v)
{
    float x, y, z;

    z = 0.0f;
    y = 0.0f;
    x = 0.0f;
    switch (n) {
    case 0:
        break;
    case 1:
        z = *unpack_values++;
        break;
    case 2:
        y = *unpack_values++;
        z = *unpack_values++;
        x = y;
        break;
    case 3:
        x = *unpack_values++;
        y = *unpack_values++;
        z = *unpack_values++;
        break;
    }
    v->in = x;
    v->out = y;
    v->v = z;
}

/* Exchanges the places of two bones; flags says which values change their sign. */
void mirror_swap_places(float *a, float *b, unsigned char flags)
{
    float t, u;

    t = *a;
    if (flags & 1) t = -t;
    u = *b;
    *a = u;
    if (flags & 1) { u = -u; *a = u; }
    *b = t;

    a++;
    t = *a;
    b++;
    if (flags & 2) t = -t;
    u = *b;
    *a = u;
    if (flags & 2) { u = -u; *a = u; }
    *b = t;

    a++;
    t = *a;
    b++;
    if (flags & 4) t = -t;
    u = *b;
    *a = u;
    if (flags & 4) { u = -u; *a = u; }
    *b = t;
}

/* Exchanges the angles of two bones; flags says which values change their sign. */
void mirror_swap_angles(short *a, short *b, unsigned char f)
{
    short t;

    SWAP(1)
    a++;
    b++;
    SWAP(2)
    a++;
    b++;
    SWAP(4)
}

/* Mirrors three angles of a bone in the middle of the body, each by its mode: 1 changes the sign, 2
   turns it to the other side (-v - 0x8000), 3 clears it. The empty case 0 is real: it makes the
   compare tree start at 1 (its own test jumps to the end and is deleted); with only cases 1-3 the
   tree is rooted at 2. */
void mirror_middle(unsigned short *q, int *p)
{
    int i;

    for (i = 0; i <= 2; i++, q++, p++) {
        switch (*p) {
        case 0:
            break;
        case 1:
            *q = -*q;
            break;
        case 2:
            *q = -*q - 0x8000;
            break;
        case 3:
            *q = 0;
            break;
        }
    }
}

/* Turns the whole skeleton into its mirror image. */
void skeleton_mirror(Node *n)
{
    int *p;
    int i;

    p = mirror_place_pairs;
    for (i = 0; i < 7; i++) {
        mirror_swap_places(((float *)&n[*p++].pos), ((float *)&n[*p++].pos), *p++);
    }
    p = mirror_bones;
    for (i = 0; i < 9; i++) {
        mirror_middle(&n[*p++].xang, p);
        p += 3;
    }
    p = mirror_angle_pairs;
    for (i = 0; i < 14; i++) {
        mirror_swap_angles(&n[*p++].xang, &n[*p++].xang, *p++);
    }
}

int weapon_mirror_0[] = {1, 0, 2, 1};

int weapon_mirror_1[] = {1, 0, 1, 0, 0, 0, 0};

/* Pairs of bones for a mirrored motion

   In the mirror image left and right change places. A pair has the bone of either side and
   which of its values change their sign (1 for x, 2 for y, 4 for z). */

/* Pairs that exchange their angles: the two bones and which angles change their sign. */
int mirror_angle_pairs[] = {
    26, 11, 3,
    27, 12, 3,
    28, 13, 3,
    29, 14, 3,
    31, 16, 3,
    32, 17, 3,
    33, 18, 3,
    34, 19, 3,
    55, 46, 3,
    56, 47, 3,
    54, 45, 3,
    57, 48, 3,
    59, 50, 6,
    60, 51, 6,
};

/* Pairs that exchange their places: the two bones and which values change their sign. */
int mirror_place_pairs[] = {
    0, 0, 1,
    1, 1, 1,
    4, 4, 1,
    9, 9, 1,
    30, 15, 1,
    33, 18, 4,
    58, 49, 1,
};

int mirror_weapon_signs = 1;

float smooth_limit = 0.625;

/* Turns the bones of the weapon into their mirror image. */
void weapon_mirror(Node *o)
{
    mirror_middle(((char *)&o->xang), weapon_mirror_0);
    mirror_middle(((char *)&o[1].xang), weapon_mirror_1);
    mirror_swap_places(((char *)&o->pos), ((char *)&o->pos), mirror_weapon_signs);
}

/* How many frames it takes to go over from one motion into another: 6 from the last one, 8 into the
   stance. */
void fade_settings_init(void)
{
    unsigned char zero = 0;

    smooth_off = zero;
    before_coma = 6;
    after_coma_default = 8;
    smooth_wait = zero;
    smooth_paused = zero;
}

/* Copies 28 matrices. */
void copy_pose(float *src, float *dst)
{
    unsigned int i;

    for (i = 0; i < 336; i++)
        *dst++ = *src++;
}

/* Copies 28 matrices turned by the angle c. */
void turn_pose(void *a, void *b, short c)
{
    int i;

    mtx_push();
    mtx_identity();
    mtx_turn_y(c);
    for (i = 0; i <= 27; i++, a += 0x30, b += 0x30) {
        mtx_push();
        mtx_mul(a);
        mtx_store(b);
        mtx_pop();
    }
    mtx_pop();
}

/* Keeps the pose as it is and begins to go over from it to the new motion. */
int fade_from_pose(int a)
{
    int v = g->mot_kind;

    if (!(v & 0x8000) && ((v & 0x24000) || (v & 0x80040000) == 0x80040000))
        return a;
    copy_pose(&g->mtx[0][0][0], &g->fade_mtx[0][0]);
    g->fade_from = 1.0 / before_coma;
    return a | 0x40;
}

/* Begins to go over to the stance that follows on this motion. */
int fade_to_stance(int a, int b)
{
    char *q = g->fade_mtx;
    char *s;
    short c;

    switch ((short)g->stance_to) {
    case 0:
        if (b != 0)
            s = ((char *)g->stances[5]);
        else
            s = ((char *)g->stances);
        break;
    case 0x80:
        if (b != 0)
            s = ((char *)g->stances[6]);
        else
            s = ((char *)g->stances[1]);
        break;
    case 3:
        if (b != 0)
            s = ((char *)g->stances[7]);
        else
            s = ((char *)g->stances[2]);
        break;
    case 0x83:
        if (b != 0)
            s = ((char *)g->stances[8]);
        else
            s = ((char *)g->stances[3]);
        break;
    case 4:
        if (b != 0)
            s = ((char *)g->stances[9]);
        else
            s = ((char *)g->stances[4]);
        break;
    case 1:
    case 2:
    case 0x7F:
    case 0x81:
    case 0x82:
    default:
        return a;
    }
    c = 0;
    if ((g->motd_kind & 0x2000800) != 0x800)
        c = -g->mov_yang;
    turn_pose(s, q, c);
    g->fade_to = 1.0 / g->after_coma;
    return a | 0x20;
}

/* Works out the poses of the five stances, each also as its mirror image. */
void player_make_stances(void)
{
    MoveList *i = g->moves;

    skeleton_set_matrices(g->nodes, 0);
    make_stance(i->stand, &g->stances[0]);
    make_stance_mirrored(i->stand, &g->stances[5]);
    make_stance(i->crouch, &g->stances[1]);
    make_stance_mirrored(i->crouch, &g->stances[6]);
    make_stance(i->guard, &g->stances[2]);
    make_stance_mirrored(i->guard, &g->stances[7]);
    make_stance(i->guard_crouch, &g->stances[3]);
    make_stance_mirrored(i->guard_crouch, &g->stances[8]);
    make_stance(i->lie, &g->stances[4]);
    make_stance_mirrored(i->lie, &g->stances[9]);
}

/* The pose of motion a at its beginning. */
void make_stance(short a, char *b)
{
    motion_unpack(a);
    skeleton_animate((int)g->nodes, tokio_joints, 0.033333335f);
    skeleton_matrices((int)g->nodes, (int)g->joints);
    copy_pose(g->mtx[0], b);
}

/* The pose of motion a at its beginning, as its mirror image. */
void make_stance_mirrored(int a, int b)
{
    motion_unpack((short)a);
    skeleton_animate((int)g->nodes, tokio_joints, 0.033333335f);
    skeleton_mirror((int)g->nodes);
    skeleton_matrices((int)g->nodes, (int)g->joints);
    copy_pose(g->mtx[0], b);
}

/* Mixes this frame's pose with the one kept from the last motion. */
void fade_from_step(void)
{
    if (smooth_wait | smooth_paused)
        return;
    if (g->flag & 0x40)
        blend_pose(g, g->fade_from);
}

/* Mixes this frame's pose with the stance that follows. */
void fade_to_step(void)
{
    if (!(smooth_wait | smooth_paused) && (g->flag & 0x20))
        blend_pose(g, 1.0 - g->fade_to);
}

/* Mixes the fighter's matrices with the kept ones: the share s of the new. */
void blend_pose(Player *o, float s)
{
    float (*p)[12], (*q)[12];
    float a, b;
    unsigned int i;

    q = o->fade_mtx;
    p = o->mtx[0];
    if ((o->mot_kind & 0x4000000) && (o->flag & 0x20)) {
        a = (*p)[9];
        b = (*p)[11];
    } else {
        b = 0.0f;
        a = 0.0f;
    }
    for (i = 0; i < 28; i++, p++, q++)
        blend_matrix(*p, *p, *q, s, a, b);
}

/* Mixes two matrices and makes the axes of the result square again. */
void blend_matrix(float *out, float *a, float *b, float t, float dx, float dz)
{
    Vec3 v, d, w, c;
    float s, len, k;

    s = 1.0 - t;
    v.x = out[0] = t * a[0] + s * b[0];
    v.y = out[3] = t * a[3] + s * b[3];
    v.z = out[6] = t * a[6] + s * b[6];
    len = sqrt_fast(v.x * v.x + v.y * v.y + v.z * v.z);
    if (len > 1.1920929e-07f) {
        k = 1.0 / len;
        out[0] *= k;
        out[3] *= k;
        out[6] *= k;
    }
    w.x = t * a[1] + s * b[1];
    w.y = t * a[4] + s * b[4];
    w.z = t * a[7] + s * b[7];
    c.x = v.y * w.z - v.z * w.y;
    c.y = v.z * w.x - v.x * w.z;
    c.z = v.x * w.y - v.y * w.x;
    d.x = c.y * v.z - c.z * v.y;
    d.y = c.z * v.x - c.x * v.z;
    d.z = c.x * v.y - c.y * v.x;
    len = sqrt_fast(d.x * d.x + d.y * d.y + d.z * d.z);
    if (len > 1.1920929e-07f) {
        k = 1.0 / len;
        out[1] = d.x * k;
        out[4] = d.y * k;
        out[7] = d.z * k;
    }
    len = sqrt_fast(c.x * c.x + c.y * c.y + c.z * c.z);
    if (len > 1.1920929e-07f) {
        k = 1.0 / len;
        out[2] = c.x * k;
        out[5] = c.y * k;
        out[8] = c.z * k;
    }
    out[9] = t * (a[9] - dx) + s * b[9] + dx;
    out[10] = t * a[10] + s * b[10];
    out[11] = t * (a[11] - dz) + s * b[11] + dz;
}

float blend_test_ratio = 0.5;

short adj_yang = 0;                /* only a debug window shows it: ADJ  YANG */

/* A test of blend_matrix that a debug window shows. Nothing calls it. */
void blend_test(void)
{
    mtx_push();
    mtx_identity();
    mtx_store(blend_test_a);
    mtx_turn_x(0x1555);
    mtx_store(blend_test_b);
    blend_matrix(blend_test_out, blend_test_a, blend_test_b, blend_test_ratio, 0.0f, 0.0f);
    mtx_pop();
}

short adj_zang = 0;

/* Turns the head to the opponent's. Nothing calls it. */
void player_look_at_foe(int flags, Out *out)
{
    Vec3 *n;
    Vec3 *p, *q;
    float dx, dy, dz;
    short a, b;
    int c;

    n = g->points;
    p = &n[2];
    n = g2->points;
    q = &n[2];
    dx = q->x - p->x;
    dz = q->z - p->z;
    dy = q->y - p->y;

    a = atan2_angle(-dz, dx);
    dx = sqrt_fast(dx * dx + dz * dz);
    b = atan2_angle(dy, dx);
    c = -a;
    g->t_zang = g->gyang + c;
    g->t_yang = b - 0x4000;
    g->n_yang = b;
    g->n_zang = c;
    if (g->t_zang > 0x2000)
        a = 0x4000;
    else if (g->t_zang < -0x2000)
        a = 0;
    else
        a = g->t_zang + 0x2000;
    if (g->t_yang > 0x2000)
        b = 0x4000;
    else if (g->t_yang < -0x2000)
        b = 0;
    else
        b -= 0x2000;
    if (flags & 0x400) {
        a = smooth_angle(g->look_zang, a);
        b = smooth_angle(g->look_yang, b);
    }
    g->look_zang = a;
    g->look_yang = b;
    out->s2 = g->kao_yang = b + (short)(adj_zang - 0x2000);
}

/* Another way to turn the head to the opponent's: puts the direction to it, seen from the way the
   body faces, into kao. Nothing calls it. */
void player_look_at_foe_2(void)
{
    Vec3 v;
    Vec3 *p, *a, *b;
    float dx, dy, dz, k;

    p = g->points;
    a = &p[2];
    p = g2->points;
    b = &p[2];
    dx = b->x - a->x;
    dy = b->y - a->y;
    dz = b->z - a->z;
    k = rsqrt_fast(dx * dx + dy * dy + dz * dz);
    dx *= k;
    dy *= k;
    dz *= k;
    mtx_push();
    mtx_identity();
    mtx_turn_y(g->gyang);
    mtx_vec_to(&v, dx, dy, dz);
    mtx_pop();
    g->kao.x = v.x;
    g->kao.y = v.y;
    g->kao.z = v.z;
}

/* Lets the head go back. Nothing calls it. */
void player_look_back(void)
{
    g->kao.x *= sink_speed_back;
    g->kao.y *= sink_speed_back;
    g->kao.z *= sink_speed_back;
}

float smooth_ratio = 0.8;

/* Goes a share of the way from angle a to angle b. */
short smooth_angle(unsigned short a, unsigned short b)
{
    float k = smooth_ratio;
    float x = (int)a, y = (int)b;

    return x * k + y * (1.0 - k);
}

/* Moves half of the turn of each thigh about z to the hip above it (k_hip and momo in
   bone_names). */
void skeleton_split_hips(Node *n)
{
    short t;

    t = half_angle(n[56].zang);
    n[56].zang -= t;
    n[54].zang += t;
    t = half_angle(n[47].zang);
    n[47].zang -= t;
    n[45].zang += t;
}

/* Half of an angle from 0 to 0x4000; of one from -0x8000 to -0x4000, half of what it is beyond
   -0x4000; 0 for all others. */
short half_angle(short x)
{
    if ((unsigned short)(x - 1) <= 0x3FFE)
        return x >> 1;
    if ((unsigned short)(x + 0x7FFF) <= 0x3FFE)
        return (x + 0x4000) >> 1;
    return 0;
}

float sink_speed_a = 0.2;

float sink_speed_n = 0.08;

/* The bones that hang on each bone

   skeletons.c points here; each list ends where the bone's count says. Before the lists how
   far hands and feet give way at most when something touches them, and how fast they come back
   (foot_give_way); the limits for the head and the chest are only shown in a debug window.
   Behind the lists numbers of the loader of textures, which the debug window TEX shows. */

float sink_speed_back = 0.9;

float unused_after_sink_speed_back = 0.8;

float sink_kao_max = 0.2;

float sink_mune_max = 0.2;

float sink_te_max = 0.15;

float sink_asi_max = 0.25;

unsigned char children_1[] = {1, 0, 0, 0};

unsigned char children_2_42[] = {2, 42, 0, 0};

unsigned char children_3[] = {3, 0, 0, 0};

unsigned char children_4_41[] = {4, 41, 0, 0};

unsigned char children_5[] = {5, 0, 0, 0};

unsigned char children_6_11_26[] = {6, 11, 26, 0};

unsigned char children_7[] = {7, 0, 0, 0};

unsigned char children_8[] = {8, 0, 0, 0};

unsigned char children_9_10[] = {9, 10, 0, 0};

unsigned char children_12_22[] = {12, 22, 0, 0};

unsigned char children_13[] = {13, 0, 0, 0};

unsigned char children_14_21[] = {14, 21, 0, 0};

unsigned char children_15_20[] = {15, 20, 0, 0};

unsigned char children_16[] = {16, 0, 0, 0};

unsigned char children_17[] = {17, 0, 0, 0};

unsigned char children_18[] = {18, 0, 0, 0};

unsigned char children_19[] = {19, 0, 0, 0};

unsigned char children_23[] = {23, 0, 0, 0};

unsigned char children_24_25[] = {24, 25, 0, 0};

unsigned char children_27_37[] = {27, 37, 0, 0};

unsigned char children_28[] = {28, 0, 0, 0};

unsigned char children_29_36[] = {29, 36, 0, 0};

unsigned char children_30_35[] = {30, 35, 0, 0};

unsigned char children_31[] = {31, 0, 0, 0};

unsigned char children_32[] = {32, 0, 0, 0};

unsigned char children_33[] = {33, 0, 0, 0};

unsigned char children_34[] = {34, 0, 0, 0};

unsigned char children_38[] = {38, 0, 0, 0};

unsigned char children_39_40[] = {39, 40, 0, 0};

unsigned char children_43[] = {43, 0, 0, 0};

unsigned char children_44_63[] = {44, 63, 0, 0};

unsigned char children_45_54[] = {45, 54, 0, 0};

unsigned char children_46[] = {46, 0, 0, 0};

unsigned char children_47[] = {47, 0, 0, 0};

unsigned char children_48_53[] = {48, 53, 0, 0};

unsigned char children_49_52[] = {49, 52, 0, 0};

unsigned char children_50[] = {50, 0, 0, 0};

unsigned char children_51[] = {51, 0, 0, 0};

unsigned char children_55[] = {55, 0, 0, 0};

unsigned char children_56[] = {56, 0, 0, 0};

unsigned char children_57_62[] = {57, 62, 0, 0};

unsigned char children_58_61[] = {58, 61, 0, 0};

unsigned char children_59[] = {59, 0, 0, 0};

unsigned char children_60[] = {60, 0, 0, 0};

/* Lets a foot give way while the opponent's body touches only that leg. */
void foot_give_way(Vec3 *p, int mask, unsigned char *t)
{
    int a = g2->old_touch;
    float v = p->z;
    int f = g->mot_kind;
    float d;

    if (!(a & ~mask) && (a & mask) && !(f & 0x8080000)) {
        if (f & 0x800000)
            d = coli_ptr->coli_sink_r * sink_speed_a;
        else
            d = coli_ptr->coli_sink_r * sink_speed_n;
        if (g->en_flag < 0 && !(g->mot_kind & 0x20000)) {
            v -= d;
            if (v < -sink_asi_max)
                v = -sink_asi_max;
        } else {
            v += d;
            if (v > sink_asi_max)
                v = sink_asi_max;
        }
        *t = 4;
    } else {
        if (*t != 0) {
            --*t;
            return;
        }
        if ((float)__builtin_fabs(v) < 0.001)
            v = 0;
        else
            v *= sink_speed_back;
    }
    p->z = v;
}

/* Lets a hand give way while the opponent's body touches only that arm. Nothing calls it. */
void hand_give_way(Vec3 *p, int mask, unsigned char *t)
{
    int a = g2->old_touch;
    float v = p->z;
    int f = g->mot_kind;

    if (!(a & ~mask) && (a & mask) && !(f & 0x80A0000)) {
        if ((g->motd_kind & 0x800000) && g->mot_coma >= g->motd_main) {
            v = 0;
            *t = 0;
        } else {
            v += coli_ptr->coli_sink_r * sink_speed_n;
            if (v > sink_te_max)
                v = sink_te_max;
            *t = 4;
        }
    } else {
        if (*t != 0) {
            --*t;
            return;
        }
        if ((float)__builtin_fabs(v) < 0.001)
            v = 0;
        else
            v *= sink_speed_back;
    }
    p->z = v;
}

/* Sets head, chest, hands and feet of both fighters back. */
void players_clear_give_way(void)
{
    g = player0_ptr;
    player_clear_give_way();
    g = player1_ptr;
    player_clear_give_way();
}

/* Sets head, chest, hands and feet of one fighter back. */
void player_clear_give_way(void)
{
    int zero = 0;

    vec_clear(&g->kao);
    vec_clear(&g->mune);
    vec_clear(&g->te_r);
    vec_clear(&g->te_l);
    vec_clear(&g->asi_r);
    vec_clear(&g->asi_l);
    g->kao_wait = zero;
    g->mune_wait = zero;
    g->te_r_wait = zero;
    g->te_l_wait = zero;
    g->asi_r_wait = zero;
    g->asi_l_wait = zero;
    coli_ptr->coli_sink_r = 0.0f;
    coli_ptr->coli_sink_e = 0.0f;
}
