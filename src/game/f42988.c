/* FUNC 0x42988 0x1F0 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void player_turn_by_rule(signed char);

/* Turns the fighter towards the opponent, by the rule for what they do. */
void player_turn_to_foe(void)
{
    int a, b, c;

    g->turned = 0;
    if (g->turn_flag & 1)
        return;
    a = g->mot_kind;
    b = g->mot_kind2;
    c = g2->last_mot_kind;
    if (g->motd_kind & 0x10000) {
        player_turn_by_rule(5);
    } else if (g->turn_flag & 4) {
        player_turn_by_rule(9);
    } else if (b & 0x1000) {
        player_turn_by_rule(7);
    } else if ((a & 0x800000) && g->attk_point == 4) {
        player_turn_by_rule(6);
    } else {
        if (a & 0x8000)
            if (a & 0x10000)
                return;
        if (a & 0x23200)
            return;
        if (b & 0x40000)
            return;
        if (a & 0x4000) {
        if (!(c & 0x8080000))
            player_turn_by_rule(1);
    } else if (b & 0x20) {
        if (g->motd_kind & 0x800000) {
            if (a & 0x800000)
                player_turn_by_rule(8);
        } else
            player_turn_by_rule(0);
    } else if (a & 0x40000) {
        player_turn_by_rule(0);
    } else {
        if (g2->last_mot_kind2 & 0x20) {
            if (g->motd_kind & 0x800000) {
                if (b & 0x8000)
                    player_turn_by_rule(8);
                return;
            }
            if (c & 0x20000000) {
                player_turn_by_rule(0);
                return;
            }
        }
        if (a & 0x2000) {
            if (a & 0x40000000)
                player_turn_by_rule(3);
        } else if (a & 0x20000000) {
            if (!(g->motd_kind & 0x800000))
                player_turn_by_rule(0);
        } else if (a & 0x200008) {
            player_turn_by_rule(1);
        } else if ((a & 0x8080000) == 0x80000) {
            player_turn_by_rule(1);
        } else if ((a & 0x8020000) == 0x8020000) {
            player_turn_by_rule(0);
        } else if ((a & 0x40000000) && !(c & 0x10000) && (a & 0x800000)) {
            if (c & 0x24000)
                player_turn_by_rule(0);
            else
                player_turn_by_rule(8);
        }
        }
    }
}
