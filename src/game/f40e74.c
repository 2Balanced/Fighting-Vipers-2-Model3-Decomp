/* FUNC 0x40E74 0x248 */
/* RODATA 0xA1510 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern const signed char nearest_quarter[16];
extern const unsigned short quarter_yangs[4];

/* Sets both fighters up for a throw: messages, counters and the angles at the wall. */
void player_start_throw(unsigned char *p)
{
    int w = g->command.w;
    int f = g->mot_kind;
    int v, u, t, v2;
    signed char a, b;

    g->throwing = 1;
    g2->motd_damage = p[1];
    g2->message = 0;
    if (w & 0x400000)
        g->message = 7;
    else
        g->message = 5;
    if (g2->motd_kind < 0) {
        if (w & 0x400000)
            g->message = 8;
        else
            g->message = 6;
    }
    if (!(f & 0x1000)) {
        if (g2->combo_damage == 0 && !(g->mot_kind & 0x2000)) {
            g2->nage_combo_cnt = 0;
        } else {
            g2->nage_combo_cnt++;
            g->message = 9;
        }
    } else {
        g2->nage_combo_cnt = 1;
        g2->message = 10;
        g->message = 0;
    }
    if (g->command.w & 0xC0000) {
        g->flag &= 0xFDDFFFFF;
        g2->flag &= 0xFDDFFFFF;
        g->mot_kind &= ~0x400;
        g2->mot_kind &= ~0x400;
    } else {
        w = g->flag;
        t = g->mot_kind;
        u = g2->flag;
        w &= ~0x2000000;
        w |= u & 0x2000000;
        w &= ~0x200000;
        w |= u & 0x200000;
        v2 = g2->mot_kind;
        g->flag = w;
        t = (t & ~0x400) | (v2 & 0x400);
        g->mot_kind = t;
    }
    if (g->mot_kind & 0x3000)
        return;
    if (g2->mot_kind & 0x3000)
        return;
    if (g->mot_kind2 & 0xC0000)
        return;
    if (g2->mot_kind2 & 0xC0000)
        return;
    v = g->command.w;
    b = nearest_quarter[(unsigned short)g->gyang >> 12];
    a = b;
    if (!(v & 0x800000))
        b += 2;
    if (v & 0x80000)
        b -= 1;
    else if (v & 0x40000)
        b += 1;
    g->throw_wall = a;
    g->to_walls[0].x = g->to_walls[1].y = g->to_walls[2].x = g->to_walls[3].y = 0;
    g->to_walls[0].y = -g->remain[0];
    g->to_walls[1].x = g->remain[1];
    g->to_walls[2].y = g->remain[2];
    g->to_walls[3].x = -g->remain[3];
    g->yang = quarter_yangs[a];
    g2->yang = quarter_yangs[b & 3];
    g->mov_yang = 0;
    g2->mov_yang = 0;
    g->mot_kind &= ~0x2000000;
    g2->mot_kind &= ~0x2000000;
}
