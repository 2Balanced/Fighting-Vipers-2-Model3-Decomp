/* FUNC 0x44638 0x9C */
/* RODATA 0xA14DC */
#include "player.h"

extern unsigned int debug_switches;

const short grace_hand_film[] = {5094, 5095, 5096, 5089, 5090, 5091, 5092, 5097};

/* Picks the model of one hand. */
void player_set_hand(int unused, HandPose *cfg, short *tbl, int *out)
{
    int v = cfg->flag;

    if (v < 0) {
        if (!(v & 0x8000000)) {
            *out = tbl[cfg->shape];
            v &= 0x7FFFFFFF;
        } else {
            *out = grace_hand_film[cfg->time >> 1];
            if (debug_switches & 0x4000000)
                return;
            cfg->time++;
            if ((short)cfg->time > 15) {
                cfg->shape = 1;
                cfg->time = 0;
                v &= 0x7FFFFFFF;
                v &= 0xF7FFFFFF;
            }
        }
    } else {
        *out = tbl[cfg->shape];
    }
    cfg->flag = v;
}
