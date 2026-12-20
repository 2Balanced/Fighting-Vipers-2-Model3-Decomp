/* FUNC 0x44354 0x160 */
#include "player.h"

register Player *g asm("r14");

extern unsigned char random_hash(void);

/* Blinks now and then. */
void player_blink(void)
{
    int n = g->blink_time;

    if (n != 0) {
        if ((g->blink_time = n - 1) == 0) {
            if (g->blink_flag & 1) {
                if (g->blink_flag & 2)
                    g->eyes = 3;
                else
                    g->eyes = 0;
                g->blink_flag = 0;
                g->blink_time = 0x40;
            }
        }
        return;
    }
    switch (g->chara) {
    case 0:
    case 2:
    case 3:
    case 7:
    case 10:
    case 11:
        g->blink_flag = 0;
        if (g->eyes != 0 && g->eyes != 3)
            return;
        if (g->eyes == 3)
            g->blink_flag |= 2;
        break;
    default:
        if (g->eyes != 0)
            return;
        break;
    }
    if (!(random_hash() & 0x7F)) {
        g->blink_flag |= 1;
        g->blink_time = 4;
        if (g->blink_flag & 2)
            g->eyes = 4;
        else
            g->eyes = 2;
    }
}
