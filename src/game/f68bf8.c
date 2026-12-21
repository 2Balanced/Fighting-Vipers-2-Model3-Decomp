/* FUNC 0x68BF8 0x318 */
/* RODATA 0xB21F0 */
#include "player.h"

register Player *g asm("r14");

extern float stage_gravity, coma_step, stage_x, cage_height;
extern unsigned char round_end;
extern float ground_height(float, float);
extern void sound_play_game(int);

/* A piece falls and bounces off the ground, and off the walls where it isn't higher than they are. */
void armor_piece_move(ArmorPiece *p)
{
    int f = p->flag;
    float x = p->pos.x;
    float y = p->pos.y;
    float z = p->pos.z;
    float vx = p->spd.x;
    float vy = p->spd.y;
    float vz = p->spd.z;
    float h = p->height + ground_height(x, z);
    float lim, k;
    short n;

    if (!(f & 1))
        return;
    if ((f & 6) == 6)
        return;
    if (f & 2) {
        y = h;
    } else {
        vy -= stage_gravity * coma_step;
        x += vx;
        y += vy;
        z += vz;
        if (y < h && vy < 0.0) {
            vy *= -(2.0 / p->weight * 0.2 + 0.3);
            y = h;
            n = p->bounces;
            n++;
            p->bounces = n;
            if ((float)__builtin_fabs(vy) < 0.001 || n > 6 || round_end == 3) {
                vx = vy = vz = 0;
                p->flag = f | 2;
            } else {
                vx *= 0.8;
                vz *= 0.8;
            }
            if (n == 1)
                sound_play_game(0xA02E03);
        }
    }
    lim = stage_x - p->radius;
    k = -0.4f;
    if (!(f & 8)) {
        if ((float)__builtin_fabs(x) > lim) {
            if (y < cage_height) {
                if (x < 0) {
                    if (!(g->touch & 8)) {
                        vx *= k;
                        x = -lim;
                    }
                } else {
                    if (!(g->touch & 2)) {
                        vx *= k;
                        x = lim;
                    }
                }
            } else {
                f |= 8;
                p->flag = f;
            }
        }
        if (!(f & 8)) {
            if ((float)__builtin_fabs(z) > lim) {
                if (y < cage_height) {
                    if (z < 0) {
                        if (!(g->touch & 1)) {
                            vz *= k;
                            z = -lim;
                        }
                    } else {
                        if (!(g->touch & 4)) {
                            vz *= k;
                            z = lim;
                        }
                    }
                } else {
                    f |= 8;
                    p->flag = f;
                }
            }
        }
    }
    p->pos.x = x;
    p->pos.y = y;
    p->pos.z = z;
    p->spd.x = vx;
    p->spd.y = vy;
    p->spd.z = vz;
}
