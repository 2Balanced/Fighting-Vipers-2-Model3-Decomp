/* FUNC 0x45CC4 0x3C */
#include "player.h"

/* The radius of each part of the body: the fighter's own times the factor for the moment. */
void player_part_radii(Player *m)
{
    float *a = m->ball_scale, *b = m->ball_ground, *c = m->ball_radius;
    int i;

    for (i = 0; i < 32; i++)
        *c++ = *b++ * *a++;
}
