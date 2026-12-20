/* FUNC 0x4601C 0xC8 */
#include "player.h"

register Player *p1 asm("r14");
register Player *p2 asm("r15");

extern void hit_player_1(void);
extern void hit_player_0(void);

/* Of two attacks that hit in the same frame the one with more damage counts; if they are equal, one
   from a jump (attack point 3), then the faster one; else both. */
void coli_settle_hits(int a, int b)
{
    if (a && b) {
        unsigned char x = p1->motd_damage;
        unsigned char y = p2->motd_damage;
        if (x > y)
            hit_player_1();
        else if (x < y)
            hit_player_0();
        else {
            unsigned char u = p1->attk_point;
            unsigned char v = p2->attk_point;
            if (u == 3 && v != 3)
                hit_player_1();
            else if (u != 3 && v == 3)
                hit_player_0();
            else {
                unsigned short s = p1->motd_main;
                unsigned short t = p2->motd_main;
                if (s < t)
                    hit_player_1();
                else if (s > t)
                    hit_player_0();
                else {
                    hit_player_1();
                    hit_player_0();
                }
            }
        }
    } else if (a) {
        hit_player_1();
    } else if (b) {
        hit_player_0();
    }
}
