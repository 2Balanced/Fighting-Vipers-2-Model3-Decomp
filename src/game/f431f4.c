/* FUNC 0x431F4 0x300 */
/* RODATA 0xA1558 */
/* DATA 0x274750 */
#include "move.h"
#include "player.h"

typedef struct {
    float lo, hi;
} Range;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern MoveHead *moves[];
extern unsigned short *CROM_MOTIONS[];
extern unsigned char D_7AC38[], attk_unit_limbs[];
extern Range attk_factor_limits[];
extern void player_clear_trails(void);

extern unsigned char *move_stop();
extern unsigned char *move_next();
extern unsigned char *move_frames();
extern unsigned char *move_jump();
extern unsigned char *move_attack();
extern unsigned char *move_throw();
extern unsigned char *move_lands_at();
extern unsigned char *move_turned();
extern unsigned char *move_events();
extern unsigned char *move_leap();
extern unsigned char *move_choice();
extern unsigned char *move_blow_kind();
extern unsigned char *move_cancel();
extern unsigned char *move_reversal();
extern unsigned char *move_damage_by_distance();
extern unsigned char *move_unused_15();
extern unsigned char *move_unused_16();
extern unsigned char *move_unused_17();
extern unsigned char *move_answer();
extern unsigned char *move_throw_offset();
extern unsigned char *move_break_fall();
extern unsigned char *move_rise_cancel();
extern unsigned char *move_throw_on_hit();
extern unsigned char *move_unused_23();
extern unsigned char *move_mash();
extern unsigned char *move_unused_25();
extern unsigned char *move_attack_size();
extern unsigned char *move_damage_by_hold();
extern unsigned char *move_weapon_motion();

/* The commands in the data of a move, by their first byte. Each sets something in the fighter's
   record and returns the address of the next one. */
unsigned char *(*motion_commands[])(unsigned char *) = {
    move_stop, move_next, move_frames, move_jump, move_attack, move_throw, move_lands_at, move_turned,
    move_events, move_leap,
    move_choice, move_blow_kind, move_cancel, move_reversal, move_damage_by_distance, move_unused_15,
    move_unused_16, move_unused_17, move_answer, move_throw_offset,
    move_break_fall, move_rise_cancel, move_throw_on_hit, move_unused_23, move_mash, move_unused_25,
    move_attack_size, move_damage_by_hold, move_weapon_motion,
};

/* Reads the data of move n: clears what belongs to the last one and runs the commands. */
void start_move(short n)
{
    unsigned char *p;
    int f;

    g->next_move = 0;
    g->mov_yang = 0;
    g->jump_land = 0;
    g->mash_presses = 0;
    g->rise_cancel = 0;
    g->nChoices = 0;
    g->free_frame = 0;
    g->b1A7C = 0;
    g->blow_kind = 0;
    g->cancel_last = 0;
    g->weapon_flag = 0;
    g->hands[0].shape = 1;
    g->hands[1].shape = 1;
    g->event_hurts = 0;
    g->phase = 0;
    g->fall_damage = 0;
    g->turn_flag = 0;
    g->wall_no = 0;
    g->tire_flag = 0;
    g->effect_bits = 0;
    g->part_effect = 0;
    g->strength = 0;
    g->jump_off = -1;
    g->jump_weight = 1.0f;
    g->up_factor = 0;
    g->attk_scale = 0;
    if (n == 0)
        return;
    n--;
    p = (unsigned char *)moves[n];
    g->prev_mot_kind = g->mot_kind;
    g->prev_motd_kind = g->motd_kind;
    g->prev_motd_follow2 = g->motd_follow2;
    g->motd_follow2 = g->motd_follow1 = g->motd_leng = *CROM_MOTIONS[n * 6];
    f = ((MoveHead *)p)->status;
    g->motd_kind = f;
    f &= ~0x400;
    if (f & 0x2000000)
        g->mov_yang = -0x8000;
    if (f & 0x1000)
        f &= ~0x20000;
    g->mot_kind = f;
    g->mot_kind2 = g->motd_kind2 = ((MoveHead *)p)->more;
    g->stance_from = ((MoveHead *)p)->from;
    g->stance_to = ((MoveHead *)p)->to;
    p += sizeof(MoveHead);
    do
        p = motion_commands[*p](p);
    while (p != 0);
    if (!(g->mot_kind2 & 0x800))
        player_clear_trails();
    if (g->flag & 0x2000000) {
        g->mov_yang = -g->mov_yang;
        g->attk_angle = -g->attk_angle;
        g->b1A78 = D_7AC38[g->b1A78];
    }
    if (g->motd_kind & 0x800000) {
        short a = g->motd_main;
        short b = g->motd_follow2;

        if (!(g2->old_flag & 0x24000000)) {
            g->prev_attk_limbs = g->attk_limbs;
            g->prev_frames_left = g->prev_motd_follow2 - g->old_mot_coma;
            g->f1A14 = g->f1A10;
            if ((g->attk_limbs = attk_unit_limbs[g->attk_unit]) != 0) {
                float len = 0;
                float fa, fb, x;
                short sa, sb;
                int k;
                float lo, hi;

                len *= 0.9;
                x = len / g->en_dist;
                sa = a << 8;
                sb = b << 8;
                fa = sa;
                fb = sb - sa;
                k = g->attk_point;
                lo = attk_factor_limits[k].lo;
                hi = attk_factor_limits[k].hi;
                x = x > hi ? hi : x < lo ? lo : x;
                g->f1A0C = x / fa;
                g->f1A10 = x / fb;
                return;
            }
        }
    }
    g->attk_limbs = 0;
}
