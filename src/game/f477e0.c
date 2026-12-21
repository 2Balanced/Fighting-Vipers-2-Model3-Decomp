/* FUNC 0x477E0 0x384 */
/* RODATA 0xA1718 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");

extern float hang_height, hang_width, stage_x;
extern unsigned char sko_state;
extern void player_move_by(Player *, float, float, float);
extern void player_slide_on_wall(Player *, float *, float *);

/* Pushes one fighter back from the walls, or over one for a fighter who comes down on top of it. */
void player_push_from_wall(Player *p)
{
    float ax, az, y, top, hi, lo, lim, out, step;
    short t;
    int i;
    Vec3 *q;

    ax = __builtin_fabs(p->gpos.x);
    az = __builtin_fabs(p->gpos.z);
    y = p->gpos.y;
    if (p->wall_stop != 0) {
        if (p->mot_kind & 0x1000) {
            p->wall_stop = 0;
            player_move_by(p, p->coli_wall.x, p->coli_wall.y, p->coli_wall.z);
        }
        if (!(p->wall_stop & 2) && sko_state == 0) {
            top = hang_height;
            hi = top + 0.2;
            lim = stage_x + hang_width;
            out = lim + 0.2;
            lo = top - 0.2;
            if (y < hi && y > top) {
                if (ax < out && az < out) {
                    if (ax > stage_x || az > stage_x) {
                        p->wall_stop |= 2;
                        p->follow_kind = 0x1F;
                        p->follow_move = 0x7A6;
                        p->flag &= ~0x20000000;
                        p->pos.y = top;
                        p->spd.x = 0;
                        p->spd.y = 0;
                        p->spd.z = 0;
                        if (p->touch & 1) {
                            p->pos.z = -lim;
                            p->gpos.z = -lim;
                            p->gyang = -0x8000;
                            p->yang = -0x8000;
                        } else if (p->touch & 2) {
                            p->pos.x = lim;
                            p->gpos.x = lim;
                            p->gyang = -0x4000;
                            p->yang = -0x4000;
                        } else if (p->touch & 4) {
                            p->pos.z = lim;
                            p->gpos.z = lim;
                            p->gyang = 0;
                            p->yang = 0;
                        } else if (p->touch & 8) {
                            p->pos.x = -lim;
                            p->gpos.x = -lim;
                            p->gyang = 0x4000;
                            p->yang = 0x4000;
                        }
                    }
                }
            }
            if (y < lo) {
                step = 0.05f;
                q = p->points;
                for (i = 0; i < 28; i++, q++) {
                    if ((p->touch & 5) && __builtin_fabs(q->z) - 0.1 < stage_x) {
                        if (p->touch & 1)
                            p->pos.z -= step;
                        if (p->touch & 4)
                            p->pos.z += step;
                        break;
                    }
                    if ((p->touch & 0xA) && __builtin_fabs(q->x) - 0.1 < stage_x) {
                        if (p->touch & 2)
                            p->pos.x += step;
                        if (p->touch & 8)
                            p->pos.x -= step;
                        break;
                    }
                }
            }
        } else {
            t = p->motd_leng - 1;
            if (p->mot_coma >= t) {
                p->mot_coma = t;
                p->mot_comaf = t;
            }
        }
    } else {
        if ((p->flag & 0x4000000) && cur->wall_break != 0)
            return;
        if (!(cur->flag & 0x40) && !(p->mot_kind & 0x3000))
            player_slide_on_wall(p, &p->coli_wall.x, &p->coli_wall.z);
        player_move_by(p, p->coli_wall.x, p->coli_wall.y, p->coli_wall.z);
    }
}
