/* FUNC 0x42E88 0x36C */
/* RODATA 0xA1550 */
#include "player.h"

register Player *g asm("r14");

extern void player_end_blink(void), player_start_motion(void), player_set_ground(void);
extern void start_move(short);

/* Starts move no of the fighter: bits 0x8000 to 0x2000 of the number turn the sides round or keep
   the place. */
void set_motion_kind(unsigned char kind, unsigned short no)
{
    unsigned int a, b, f, w;
    short t;
    unsigned short u;
    int n;

    player_end_blink();
    g->mot_comaf = 1.0f;
    g->mot_coma = 1;
    g->acc.y = 0;
    g->follow_kind = 0;
    g->fall_from = 0;
    g->fall_least = 0;
    if (no != 0) {
        a = g->flag;
        b = g->mot_kind;
        t = g->mov_yang;
        a |= 0x100000;
        if (no & 0x4000) {
            g->b5D52 = 1;
            b &= ~0x6000400;
        }
        if (no & 0x2000) {
            g->b5D52 = 1;
            b &= ~0x4000400;
        }
        if (b & 0x2000000) {
            if ((kind == 1 && (b & 0x20000)) || (b & 0x10000))
                g->yang = g->gyang;
            else
                g->yang += t;
        }
        if (b & 0x4000000) {
            g->pos.x = g->gpos.x;
            g->pos.z = g->gpos.z;
        }
        if (b & 0x400)
            a ^= 0x2000000;
        if (no & 0x8000)
            a ^= 0x2000000;
        no &= 0x1FFF;
        g->mot_num = no;
        g->flag = a;
        start_move(no);
        player_start_motion();
        f = g->mot_kind;
        w = g->flag;
        if ((f & 0x400100) == 0x100 && (b & 0x2000100) == 0x2000100 && !(f & 0x2000000))
            g->yang += t;
        if (!(a & 0x20000000)) {
            if (g->get_on != 0)
                f &= ~0x8000000;
        }
        if (no & 0x8000)
            f ^= 0x400;
        if (b & 0x4000000)
            f |= 0x1000000;
        if (f & 0x800000) {
            g->attack_no++;
            g->atk_res = 0;
        }
        if ((w & 0x8000000) || !(f & 0x800000)) {
            g->hit_script_on = 0;
        } else {
            u = g->next_hit_script_on;
            g->next_hit_script_on = 0;
            if (u == 0) {
                g->hit_script_on = 0;
            } else {
                g->hit_script_on = u;
                g->hit_script = g->next_hit_script;
            }
        }
        if (!(w & 0x8000000) && (f & 0x800000)) {
            n = g->next_chance_on;
            g->next_chance_on = 0;
            if (n != 0)
                g->chance_on = n;
        }
        if (!(a & 0x20000000) && (b & 0x8000000) && (f & 0x20000) && g->jump_land != 0 && g->jump_off == 1)
            g->pos.y = g->gpos.y;
        if (g->mot_kind2 & 8) {
            if (w & 2)
                w &= ~0x800;
        }
        n = 0;
        if (f & 0x40000) {
            n |= 1;
            if (f & 0x10000000)
                n |= 2;
        }
        g->guarding = n;
        g->mot_kind = f;
        g->flag = w;
    } else {
        g->mot_num = 0;
        g->mot_kind &= 0x16028000;
    }
    player_set_ground();
    g->no_revise = g->yang;
}
