/* FUNC 0x4B650 0x5A8 */
/* RODATA 0xA1CA0 */
#include "camera.h"
#include "moves.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Camera *camera_ptr;
extern Vec2 scratch_vec;
extern void rotate_2d_to_scratch(float, float, int);
extern void play_char_sound_noted(int);
extern int set_motion_hurt(unsigned short);
extern void player_take_off(int, int), player_touch_down(int, int);
extern void take_landing_damage(void);

/* Action 29 (UKEMI): catches the fall in the air or on the ground. Upper half of the number: the
   direction. */
void act_air_recovery(void)
{
    int f = g->action.w;
    MoveList *p, *q;
    int m;
    unsigned short no, k0, n1, n2, t;
    float x, y, z, up, down, add, dx, dz;

    switch (g->step) {
    case 0:
        if (g->last_action.b[0] == 0xA && g->last_mot_coma < g->jump_off) {
            float a = g->blow_spd.x, b = g->blow_spd.y, c = g->blow_spd.z;

            g->spd.x = a;
            g->spd.y = b;
            g->spd.z = c;
        }
        p = g->moves;
        g->flag |= 0x8000000;
        if (g->land_time < g->fall_in_air || (!(g->flag & 0x10000000) && g->pos.y < 1.4)) {
            g->step = 3;
            g->action.w |= 0x400000;
            break;
        }
        if (g->recovery_kind == 1)
            k0 = p->fall_air[2] + 0x4000;
        else
            k0 = p->fall_air[0] + 0x4000;
        take_landing_damage();
        if (g->flag & 0x4000000)
            break;
        g->down_counter = 0;
        set_motion_hurt(k0);
        g->step = 1;
    case 1:
        if (g->mot_coma < g->jump_off)
            break;
        if (g->land_time > g->fall_in_air) {
            if (g2->last_strength != 5) {
                if (f & 0x20000) {
                    float a = g->spd.x * 2, b = g->spd.z * 2;

                    g->spd.x = a;
                    g->spd.z = b;
                } else if (f & 0x10000) {
                    g->spd.x = 0;
                    g->spd.z = 0;
                }
            }
            if (f & 0x100000) {
                dz = 0.05f;
                dx = 0;
            } else if (f & 0x200000) {
                dz = -0.05f;
                dx = 0;
            } else {
                dz = 0;
                dx = 0;
            }
            rotate_2d_to_scratch(dx, dz, (unsigned short)camera_ptr->yang);
            dx = scratch_vec.x;
            dz = scratch_vec.y;
            y = g->spd.y;
            x = g->spd.x - dx;
            z = g->spd.z + dz;
            g->spd.x = x;
            g->spd.z = z;
            if (f & 0x40000) {
                up = 0.375f;
                down = 2.5f;
                if (g->recovery_kind == 1)
                    add = -0.02f;
                else
                    add = 0;
            } else {
                if (f & 0x80000) {
                    up = 2.5f;
                    down = 0.75f;
                    if (g->recovery_kind == 1)
                        add = 0.03f;
                    else
                        add = 0.05f;
                } else {
                    down = 1.25f;
                    up = 1.25f;
                    add = 0.02f;
                }
                if (g->pos.y < 1.7)
                    add += 0.02;
            }
            if (y >= 0)
                y *= up;
            else
                y *= down;
            y += add;
            if (y > 0.1)
                y = 0.1f;
            g->spd.y = y;
        }
        player_take_off(g->flag, g->mot_kind);
        g->step = 2;
        break;
    case 2:
        if (g->flag & 0x20000000) {
            if (g->mot_coma < g->recovery_frame)
                break;
            g->step = 1;
            g->action.b[0] = 7;
            g->action.b[1] = 0;
            g->action_arg = 0;
            g->sankaku_step = 0;
            g->sankaku_stat = 0xC0000;
            g->flag &= ~0x8000000;
            g->mot_kind &= 0x7FFFFFFF;
            g->mot_kind |= 0x80000;
            g->air_time = g->chara_data->jump_time;
        } else {
            g->was_down = 1;
            player_touch_down(g->flag, g->mot_kind);
            play_char_sound_noted(1);
            g->step = 4;
        }
        break;
    case 3:
        no = 0;
        if (g->land_time > 0)
            break;
        m = g->action.w;
        q = g->moves;
        g->down_combo_cnt = 0;
        g->down_counter = 0;
        if (m & 0x10000) {
            if (g->en_flag & 0x80000000)
                no = q->fall2_f;
            else
                no = q->fall_f;
        } else if (m & 0x20000) {
            if (g->en_flag & 0x80000000)
                no = q->fall2_b;
            else
                no = q->fall_b;
        } else if (m & 0xC0000) {
            if (g->en_flag & 0x80000000) {
                n1 = q->fall2_r;
                n2 = q->fall2_l;
            } else {
                n1 = q->fall_l;
                n2 = q->fall_r;
            }
            if (g->flag & 0x40000000) {
                t = n1;
                n1 = n2;
                n2 = t;
            }
            if (g->flag & 0x200000) {
                t = n1;
                n1 = n2;
                n2 = t;
            }
            if (m & 0x80000)
                no = n1;
            else if (m & 0x40000)
                no = n2;
        } else {
            if (g->en_flag & 0x80000000)
                no = q->fall2;
            else
                no = q->fall;
        }
        take_landing_damage();
        if (g->flag & 0x4000000) {
            g->command_first.w = 0xB000000;
            g->mot_kind |= 0x20000;
            g->pos.y = 0;
        } else {
            set_motion_hurt(no);
            g->step = 4;
            g->pos.y = g->ypos_adjust;
        }
        break;
    case 4:
        if (g->mot_coma < g->motd_follow2)
            break;
        g->command_first.w = 0x1000000;
        g->flag &= ~0x8000000;
        g->mot_kind &= 0x7FFFFFFF;
        g->mot_kind2 &= ~0x1000;
        break;
    }
}
