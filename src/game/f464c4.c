/* FUNC 0x464C4 0x2E4 */
/* RODATA 0xA16A0 */
/* DATA 0x27491C */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char walls_behind[];
extern float reendir_gnd;
extern char *dir_nocalc_lim, *dir_nocalc_grd, *dir_nage, *dir_jump, *dir_none;
extern int atan2_angle(float, float);
extern float cos_angle(int), sin_angle(int);

float coli_lim_dist_wal = 1.5;
float coli_lim_dist_air = 0.23;
float coli_lim_ypos = 0.7;

/* The direction in which the fighters push each other. While they are very close or one of them
   guards, the last one is kept, but not in a throw. */
void coli_set_direction(void)
{
    unsigned int f1 = g->mot_kind;
    unsigned int f2 = g2->mot_kind;
    unsigned int o1 = g->older_mot_kind;
    unsigned int o2 = g2->older_mot_kind;
    unsigned int all = f1 | f2;
    int one;
    int state;
    short ang;
    float x, z, lim;

    if (((f1 & 0x8080000) && !(f2 & 0x8080000)) || (!(f1 & 0x8080000) && (f2 & 0x8080000)))
        one = 1;
    else
        one = 0;
    if (((f1 & 0x8080000) && !(o1 & 0x8080000)) || ((f2 & 0x8080000) && !(o2 & 0x8080000))) {
        cur->dir_ox = cur->dir_gx;
        cur->dir_oz = cur->dir_gz;
    }
    cur->dir_new = 0;
    cur->dir_calc = dir_none;
    g->behind_w = g->near2 & walls_behind[(g->gyang >> 12) & 0xF];
    g2->behind_w = g2->near2 & walls_behind[(g2->gyang >> 12) & 0xF];
    x = g->gpos.x - g2->gpos.x;
    z = g->gpos.z - g2->gpos.z;
    ang = atan2_angle(-z, x);
    x = sin_angle(ang);
    state = 1;
    z = -cos_angle(ang);
    cur->real_dir = ang;
    if (one) {
        if ((all & 0x80000) || ((all & 0x8000000) && g->en_dist > coli_lim_dist_air)) {
            if ((g->behind_w | g2->behind_w) == 0) {
                float a = g->y_max < coli_lim_ypos ? g->y_max : coli_lim_ypos;
                float b = g2->y_max < coli_lim_ypos ? g2->y_max : coli_lim_ypos;

                if ((all & 0x8000) || g->y_min > b || g2->y_min > a) {
                    float p = cur->dir_ox;
                    float q = cur->dir_oz;
                    float d = p * x + q * z;

                    cur->naiseki_jmp = d;
                    if (d < 0.0) {
                        cur->dir_calc = dir_jump;
                        x = -p;
                        z = -q;
                        state = 2;
                    } else {
                        x = p;
                        z = q;
                    }
                }
            }
        }
    }
    cur->dir_x = x;
    cur->dir_z = z;
    if (state == 1) {
        if (g->behind_w != 0 || g2->behind_w != 0)
            lim = coli_lim_dist_wal;
        else
            lim = reendir_gnd + 0.1;
        if (g->en_dist < lim) {
            cur->dir_calc = dir_nocalc_lim;
            state = 0;
        }
        if (all & 0x40000) {
            cur->dir_calc = dir_nocalc_grd;
            state = 0;
        }
        if (all & 0x3000) {
            cur->dir_calc = dir_nage;
            state = 1;
        }
    }
    if (state != 0) {
        cur->dir_gx = cur->dir_x;
        cur->dir_gz = cur->dir_z;
        cur->dir_new = 1;
        cur->coli_dir = atan2_angle(-cur->dir_gz, cur->dir_gx);
    }
}
