/* FUNC 0x499E8 0x2EC */
/* RODATA 0xA1B28 */
/* DATA 0x2749DC */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char walls_behind[];
extern float cos_angle(int), sin_angle(int);
extern int set_motion(unsigned short);
extern unsigned char player_hold_guard(void);

float wal_gu_mul = 0.12;

/* Action 15 (GUARD): an attack has hit the guard; the fighter is pushed back and can't act for a
   while. With a wall close behind, the opponent slides back too. */
void act_guarded_hit(void)
{
    float zero = 0;
    int *p = &g->action.w;
    short n, a, b, t;
    unsigned char st;
    int f;
    double step;

    if ((g->near & walls_behind[(g->gyang >> 12) & 0xF]) && (*p & 0x20000)) {
        float c, s;

        *p &= ~0x20000;
        c = sin_angle(g2->en_dir_yang);
        s = cos_angle(g2->en_dir_yang);
        g2->wgu_timer = 0xC;
        g2->wgu_spdx = -c * wal_gu_mul;
        g2->wgu_spdz = s * wal_gu_mul;
    }
    n = g->down_counter;
    st = g->step;
    step = 1.0;
    n--;
    if (n < 0)
        n = 0;
    g->down_counter = n;
    g->hurt_time += step;
    switch (st) {
    case 0: {
        MoveList *q = g->moves;
        unsigned short id = g->action.h[1];

        g->flag |= 0x8000000;
        g->acc.x = (g->spd.x = g->blow_spd.x) * 14.0;
        g->acc.z = (g->spd.z = g->blow_spd.z) * 14.0;
        if (id == 0) {
            if (g->guarding & 2)
                id = q->guard_crouch;
            else
                id = q->guard;
        }
        set_motion(id);
        g->mot_comaf = g->motd_main;
        g->step = ++st;
        g->mot_kind |= 0x80000000;
        g->mot_coma = g->motd_main;
    }
    case 1:
        t = g->motd_follow1;
        t--;
        if (t > g->mot_coma)
            return;
        g->step = ++st;
    case 2:
        a = g->mot_coma;
        b = g->motd_follow2;
        a--;
        b -= n;
        if (a < b || a >= g->motd_follow2) {
            g->step = ++st;
        } else {
            step = 0.5;
            g->mot_comaf -= step;
            g->mot_coma = g->mot_comaf;
            break;
        }
    case 3:
        if (n == 0) {
            g->flag &= ~0x8000000;
            g->action.w = 0;
            g->acc.x = 0;
            g->acc.z = 0;
            g->mot_kind &= 0x7FFFFFFF;
        }
        break;
    }
    if (g->last_guarded_no != g->guarded_no) {
        f = g2->last_attk_guard;
        if (f & 0xC0000000) {
            if (!(g->mot_kind & 0x10000000) || !(f & 0x20000000)) {
                if (player_hold_guard()) {
                    g->step = 3;
                    g->action.w |= 0x10000;
                }
            }
        }
    }
}
