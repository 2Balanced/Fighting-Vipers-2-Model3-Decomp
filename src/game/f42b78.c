/* FUNC 0x42B78 0x2C0 */
/* RODATA 0xA1548 */
/* DATA 0x27489C */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern const TurnRule turn_rules[];
extern const signed char nearest_quarter[16];
extern const short quarter_yangs[4];
extern float coma_step;
extern float scratch_vec[2];
extern void rotate_2d_to_scratch(int, float, float);

short revise_limit = 364;

/* Turns the fighter by rule n of the table turn_rules: the angle of a frame and how far it
   goes. */
void player_turn_by_rule(signed char n)
{
    const TurnRule *t;
    short d, a, lim;
    float x, z;

    if (n == 1) {
        if (g2->mot_kind & 0x10000)
            n = 1;
        else
            n = 0;
    }
    switch (n) {
    case 3:
        d = g2->last_yang - g->yang;
        break;
    case 7:
        d = g->en_dir_yang - g->gyang;
        break;
    case 9:
        d = quarter_yangs[g->wall_no] - g->act_yang;
        break;
    default:
        d = g->en_dir_yang - g->act_yang;
        break;
    }
    if (d > revise_limit || d < -revise_limit) {
        t = &turn_rules[n];
        a = t->most;
        lim = t->limit;
        if (t->beyond != 2 && (d < -lim || d >= lim)) {
            if (t->beyond == 1)
                return;
            if (t->beyond == 0)
                d -= 0x8000;
        }
        a = a * coma_step;
        if (d < -a)
            d = -a;
        else if (d > a)
            d = a;
        a >>= 2;
        if (d > -a && d < a)
            return;
        if (!(g->flag & 0x20000000) || !(g->jump_flag & 1)) {
            x = g->gpos.x;
            z = g->gpos.z;
            rotate_2d_to_scratch(d, g->pos.x - x, g->pos.z - z);
            x += scratch_vec[0];
            z += scratch_vec[1];
            g->pos.x = x;
            g->pos.z = z;
        }
        g->turned = d;
        g->yang += d;
    }
}

/* Rounds an angle up to the next sixteenth of a turn. */
static inline short next(int a)
{
    return (a & 0xFFF) ? a - (a & 0xFFF) + 0x1000 : a;
}

/* Turns a thrower in even steps to the wall or like the opponent. Nothing calls it. */
void player_turn_in_throw(void)
{
    unsigned int f = g->mot_kind;
    short a;
    int t;

    if (!(f & 0x3000))
        return;
    if (!(f & 0x40000000))
        return;
    if (f & 0x8000000)
        return;
    if (f & 0x2000) {
        g->yang = g2->last_yang;
        return;
    }
    a = g->yang;
    t = quarter_yangs[nearest_quarter[(next(a) >> 12) & 0xF]];
    a = t - a;
    a /= g->motd_main;
    g->yang += a;
}
