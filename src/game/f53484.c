/* FUNC 0x53484 0x608 */
/* RODATA 0xA2520 */
#include "player.h"

typedef float Mat[12];

register Player *g asm("r14");

extern unsigned char D_580F00, D_58FDA3, D_58FDA8, D_58FDAC, D_58FDAD, D_58FDAE, D_58FDAF;
extern int D_58FD4C, D_58FD50, D_591D14;
extern int D_AB414[];
extern Vec3 D_58172C;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void), player_turn_pedals(void),
    player_turn_wheels(void), fade_to_step(void), fade_from_step(void), weapon_make_pose(void);
extern int fade_to_stance(int, int);
extern void foot_give_way(Vec3 *, int, unsigned char *);
extern void skeleton_set_matrices(int, int);
extern void skeleton_animate(int, int, float);
extern void skeleton_split_hips(int), skeleton_mirror(int), skeleton_matrices(int, int);
extern void copy_word_block(void *, void *, int);
extern void rotate_2d_to_scratch(float, float, int);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(short);
extern void mtx_mul(void *), mtx_store(void *);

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
                    g->after_coma = D_58FDAE;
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
        q = (int)D_AB414;
    m = g->mot_kind;
    if (!(D_580F00 & 1)) {
        if (((D_58FD4C & 0x3000000) && !(D_58FD50 & 0x2000)) || ((D_58FD4C & 0x30000000) && (D_58FD50 & 0x200000)) || (D_58FD4C & 0xC00)) {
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
    if (!(D_580F00 & 1)) {
        if (!(m & 0xA0837000) && ((D_58FD4C & 0xC00) || ((D_58FD4C & 0x3000000) && (D_58FD50 & 0x780000))))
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
    if ((D_58FDA3 != 0 && (D_58FD4C & 0x3000000) && (D_58FD50 & 0x20000)) || (g->mot_kind & 0x10000) || D_58FDAC != 0 || (D_580F00 & 0x10))
        f &= ~0x60;
    if (!(D_591D14 & 0x4000000) && (f & 0x20) && (!(D_58FD4C & 0x3000000) || !(D_58FD50 & 0x18000)))
        fade_to_step();
    if (D_58FDA8 != 0 || (f & 0x60)) {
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
        x -= D_58172C.x;
        y -= h;
        z -= D_58172C.y;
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
    if (!(D_591D14 & 0x4000000)) {
        if (f & 0x40) {
            fade_from_step();
            g->fade_from += 1.0 / D_58FDAD;
            if (g->fade_from >= 1.01)
                f &= ~0x40;
        }
        if (f & 0x20) {
            g->fade_to += 1.0 / g->after_coma;
            if (g->fade_to >= 1.01)
                f &= ~0x20;
        }
        if (D_58FDAF != 0)
            D_58FDAF--;
    }
    g->flag = f;
}
