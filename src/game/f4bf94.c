/* FUNC 0x4BF94 0x540 */
/* RODATA 0xA1CF0 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char board_switches;
extern float coma_step;
extern void set_motion(unsigned short);
extern void player_touch_down(int, int);

/* The fighter who throws. no: 0 a throw, 1 in the air, 2 out of a jump, 3 out of the opponent's, 4
   a hold, 5 at the wall. */
void act_throw_kind(unsigned char no)
{
    int a, b, w;
    int i;
    int h;

    switch (g->step) {
    case 0:
        if (no != 3) {
            g->flag &= ~0x8000000;
            set_motion(g->action.h[1]);
        }
        switch (no) {
        case 1:
        case 2:
            if (!(g->flag & 0x10000000)) {
                g->spd.x = 0;
                g->spd.y = 0;
                g->spd.z = 0;
            }
            break;
        case 5:
            {
                int v = g->action.w;

                if (board_switches & 0x80) {
                    if (!(v & 0xF0000)) {
                        while (1)
                            ;
                    }
                }
            }
        case 0:
        case 3:
        case 4:
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
            g->acc.x = 0;
            g->acc.y = 0;
            g->acc.z = 0;
            break;
        }
        g->atk_res = 0x2000;
        g->step = 1;
        break;
    case 1:
        switch (no) {
        case 1:
            if ((g->flag | g2->last_flag) & 0x20000000)
                return;
            g->mot_comaf = g->jump_land;
            g->mot_coma = g->jump_land;
            break;
        case 2:
            a = g->flag;
            b = g->mot_kind;
            if (a & 0x20000000) {
                player_touch_down(a, b);
                g->spd.y = 0;
            } else if ((b & 0x40000000) && g->mot_coma < g->motd_follow1) {
                float x = g->pos.x;
                float t = g->motd_follow1 - g->mot_coma;
                float z;

                x += (g2->old_pos.x - x) * coma_step / t;
                z = g->pos.z;
                z += (g2->old_pos.z - z) * coma_step / t;
                b &= ~0x80000;
                g->mot_kind = b;
                g->pos.x = x;
                g->pos.z = z;
                return;
            }
            g->pos.x = g2->old_pos.x;
            g->pos.y = g2->old_pos.y;
            g->pos.z = g2->old_pos.z;
            g->yang = g2->last_yang;
            break;
        case 0:
        case 3:
        case 4:
        case 5:
            if (g->mot_kind & 0x40000000) {
                float x, z, dx, dz;

                x = g->pos.x;
                z = g->pos.z;
                dx = g2->old_pos.x - x;
                dz = g2->old_pos.z - z;
                dx = dx * (coma_step * 0.5);
                dz = dz * (coma_step * 0.5);
                g->pos.x = x + dx;
                g->pos.z = z + dz;

                g->yang = g2->last_yang;
                if (g2->nage_combo_cnt == 0)
                    g->pos.y = g->chara_data->ypos_adjust;
                return;
            }
            g->pos.x = g2->old_pos.x;
            g->pos.z = g2->old_pos.z;
            g->yang = g2->last_yang;
            if (g2->nage_combo_cnt == 0)
                g->pos.y = g->chara_data->ypos_adjust;
            break;
        }
        g->step = 2;
        break;
    case 2:
        i = g->mot_coma;
        if (g->nagerenai == 0) {
            g->throw_x = g->pos.x;
            g->throw_z = g->pos.z;
            g->throw_gx = g->gpos.x;
            g->throw_gz = g->gpos.z;
            if (g->mot_kind2 & 0x40000) {
                g->mot_kind2 &= ~0x40000;
                g->mot_kind2 |= 0x80000;
            }
        }
        if ((unsigned char)g->stance_to == 4 && (g->mot_kind & 0x8000))
            g->pos.y = 0;
        if (i < g->motd_leng) {
            if (no == 5) {
                int lo = g->to_wall_first, hi = g->to_wall_last;

                if (i > lo) {
                    if (i < hi) {
                        signed char m = g->throw_wall;
                        float t = hi - lo;
                        float x, z;

                        w = g->action.w;
                        if (w & 0x20000)
                            m += 2;
                        else if (w & 0x80000)
                            m--;
                        else if (w & 0x40000)
                            m++;
                        x = g->to_walls[m & 3].x / t;
                        z = g->to_walls[m & 3].y / t;
                        g->pos.x += x;
                        g->pos.z += z;
                        g2->pos.x += x;
                        g2->pos.z += z;
                    }
                }
            }
        } else {
            g->throwing = 0;
            if ((unsigned char)g->stance_to == 4) {
                g->down_counter = 2;
                g->command_first.w = 0xB000000;
                g->flag |= 0x8000000;
            } else if (no == 4 && (h = (unsigned short)g->next_move) != 0) {
                if (h != 0x7FFF) {
                    g->action.b[1] = 0;
                    g->action.h[1] = h;
                    g->action.b[0] = 0x29;
                    g->flag |= 0x8000000;
                }
            } else {
                g->action.w = 0;
            }
        }
        break;
    }
}
