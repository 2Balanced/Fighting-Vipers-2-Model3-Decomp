/* FUNC 0x4A084 0x874 */
/* RODATA 0xA1B90 */
#include "moves.h"
#include "player.h"

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern float stage_gravity, stage_x, cage_height, coma_step;
extern int set_motion(unsigned short);
extern void player_take_off(int, int), sound_play_game(int), play_char_sound_noted(int);
extern void act_stand(void), jump_off_wall(void);
extern float dist2(float, float, float, float);
extern void sincos_angle_to(int, float *);
extern float cos_angle(int), sin_angle(int);

/* Action 16 (RUN): running, until the opponent or a wall is near. */
void act_run(void)
{
    MoveList *p = g->moves;
    int w = g->en_flag;
    int f, k, n = 8;

    switch (g->step) {
    case 0:
        set_motion(p->walk_step_f);
        g->step = 1;
        break;
    case 1:
        if (g->mot_coma < n)
            break;
        if (!(w & 0x20000000)) {
            g->action.w = 0x3000000;
            break;
        }
        set_motion(p->run_start);
        g->mot_comaf = 10.0f;
        g->mot_coma = 10;
        g->step = 2;
    case 2:
        f = g->flag;
        k = g->mot_kind;
        if (g->touch != 0 && (short)__builtin_abs(g->yang) <= 0x3000) {
            g->action.w = 0x3000000;
            set_motion(p->walk_f);
        } else if (!(w & 0x20000000)) {
            g->action.w = 0x3000000;
        } else if (f < 0) {
            if (f & 0x2000000)
                set_motion(p->run);
            else if (k & 0x8000000)
                set_motion(p->run2);
            else
                set_motion(p->run2);
        }
        break;
    }
}

/* Actions 17 to 19: lasts as long as the motion. */
void act_wait_for_end(void)
{
    if (g->mot_coma < g->motd_leng)
        return;
    g->action.w = 0;
}

/* Action 24 (YOKE): dodging, as long as the opponent's attack lasts. */
void act_dodge(void)
{
    switch (g->step) {
    case 0:
        g->dodged_no = g2->last_attack_no;
        g->step = 1;
    case 1:
        if ((g2->last_mot_kind & 0x800000) && g2->last_attack_no == g->dodged_no) {
            g->mot_coma = g->old_mot_coma;
            g->mot_comaf = g->old_mot_comaf;
        } else {
            g->action.w = 0x1000000;
            act_stand();
        }
        break;
    }
}

/* Action 7 (JUMP). Step 0 works out the speed (towards the nearest wall, to a target, or straight
   ahead), step 1 keeps closing in on the target. `h` is one variable with two uses (z distance and
   tolerance), and sound_play_game is called in both arms of an `if`: both can only be seen in the
   original's scheduling and register numbers. */
void act_jump(void)
{
    unsigned char st = g->step;
    int f = g->action_arg;
    int w = g->action.w;
    float h;

    switch (st) {
    case 0: {
        unsigned short no;

        if (g->mot_coma < g->jump_off)
            return;
        g->sankaku_step = 0;
        no = g->action.h[1];
        g->mot_kind &= ~0x40000000;
        g->acc.x = g->acc.y = g->acc.z = 0;
        g->blow_spd.x = g->blow_spd.y = g->blow_spd.z = 0;
        g->gravity = !(f & 0x28000000) ? g->own_gravity : stage_gravity;
        if (no != 0 && no != g->mot_num)
            set_motion(no);
        if (f & 0x800000) {
            float pt[4][2];
            float d[4];
            float x, z, lim, min;
            float v = (float)(cage_height + 0.8) * 2 / 40.0f;
            unsigned char i, k;

            g->turn_flag = 4;
            g->gravity = g->own_gravity;
            g->spd.y = stage_gravity * 0.25 * 40.0 + v;
            x = g->pos.x;
            z = g->pos.z;
            lim = stage_x;
            pt[0][1] = pt[3][0] = -lim;
            pt[2][1] = pt[1][0] = lim;
            pt[0][0] = pt[2][0] = g2->old_pos.x;
            pt[1][1] = pt[3][1] = g2->old_pos.z;
            d[0] = dist2(x, z, pt[0][0], pt[0][1]);
            d[1] = dist2(x, z, pt[1][0], pt[1][1]);
            d[2] = dist2(x, z, pt[2][0], pt[2][1]);
            k = 0;
            d[3] = dist2(x, z, pt[3][0], pt[3][1]);
            min = d[0];
            for (i = 1; i < 4; i++) {
                if (min > d[i]) {
                    k = i;
                    min = d[i];
                }
            }
            g->spd.x = (pt[k][0] - x) / 30.0;
            g->spd.z = (pt[k][1] - z) / 30.0;
            g->wall_no = k;
        } else {
            float t = g->air_time;
            float v = g->gravity * g->jump_weight;

            v -= g->acc.y;
            v *= t * 0.5 + 0.5;
            v += (g->land_height - g->gpos.y) / t;
            g->land_time = g->air_time;
            g->spd.y = v;
            if (f & 0x8000000) {
                float m[2];
                float x = g->target.x, z = g->target.z;
                float a = g->leap_x, b = g->leap_y;
                float cx, cz, dx, r, d;

                sincos_angle_to(g->en_dir_yang, m);
                z -= a * m[1] - b * m[0];
                x -= -a * m[0] + b * m[1];
                cx = g->gpos.x;
                cz = g->gpos.z;
                dx = x - cx;
                h = z - cz;
                r = g->jump_reach;
                d = dx * dx + h * h;
                if (d > r * r) {
                    asm ("frsqrte %0,%1" : "=f" (d) : "f" (d));
                    r *= d;
                    x = dx * r + cx;
                    z = h * r + cz;
                }
                g->target.x = x;
                g->target.z = z;
            } else {
                float s = g->jump_dir;
                float lim = t * 0.05;
                unsigned short ang;

                if (!(f & 0x40000000)) {
                    float n;

                    if (f & 0x20000000) {
                        if (f & 0x4000000)
                            n = 0.09f;
                        else
                            n = 0.05f;
                    } else {
                        if (f & 0x4000000)
                            n = 0.09f;
                        else
                            n = 0.05f;
                    }
                    lim = t * n;
                }
                if (s != 0 && !(f & 0x4000000)) {
                    float r, v;

                    v = 0;
                    h = 0.4f;
                    r = g->en_dist;
                    if (g->en_flag < 0) {
                        v = r;
                        if (v >= 0)
                            v = -v;
                    }
                    if (lim < v + h)
                        lim = lim < v - h ? lim : v - h;
                    if (r <= 0.8) {
                        if (v < 0) {
                            v += h;
                            lim = lim >= v ? lim : v;
                        } else {
                            v -= h;
                            lim = lim <= v ? lim : v;
                        }
                    }
                }
                s *= lim / t;
                ang = g->yang;
                g->spd.x = s * sin_angle(ang);
                g->spd.z = -s * cos_angle(ang);
            }
        }
        player_take_off(g->flag, g->mot_kind);
        g->step = st + 1;
        if (f & 0x8000000)
            sound_play_game(0xA02E06);
        else
            sound_play_game(0xA02E06);
        break;
    }
    case 1:
        if ((f & 0x10000000) && g->land_time <= g->land_lead) {
            f &= ~0x10000000;
            g->action_arg = f;
            if (g->mot_num != g->action.h[1])
                set_motion(w);
        }
        if (f & 0x8000000) {
            unsigned short n = g->land_time;

            if (n != 0) {
                float k = n;
                float x, z, dx, dz;

                x = g->pos.x;
                k = 1.0f / k;
                k *= coma_step;
                dx = g->target.x;
                dx -= g->gpos.x;
                dz = g->target.z;
                dz -= g->gpos.z;
                dx *= k;
                dz *= k;
                x += dx;
                z = g->pos.z;
                z += dz;
                g->pos.x = x;
                g->pos.z = z;
            }
        }
        if (g->flag & 0x20000000) {
            jump_off_wall();
        } else {
            if (f & 0x20000000)
                play_char_sound_noted(2);
            else
                play_char_sound_noted(1);
            g->sankaku_stat = 0;
            g->sankaku_step = 0;
            g->action.w = 0;
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
            g->acc.x = 0;
            g->acc.y = 0;
            g->acc.z = 0;
            if (g->mot_coma < g->motd_follow2)
                g->mot_kind |= 0x80000000;
        }
        break;
    }
}
