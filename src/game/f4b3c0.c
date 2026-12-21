/* FUNC 0x4B3C0 0x290 */
/* RODATA 0xA1C90 */
#include "player.h"

register Player *g asm("r14");

extern float stage_gravity;
extern int set_motion_hurt(unsigned short);
extern void player_touch_down(int, int), player_take_off(int, int), player_hits_wall(void),
    player_land_hurt(void);

/* Action 10 (DOWN): flies through the air after a hit and falls to the ground. */
void act_fall(void)
{
    unsigned char n;

    switch (g->step) {
    case 0:
        g->sankaku_stat = g->script = 0;
        g->spd.y = 0;
        g->sankaku_step = 0;
        g->flag |= 0x8000000;
        g->acc.x = g->acc.y = g->acc.z = 0;
        n = g->action.b[1];
        if (n == 1) {
            g->mot_kind &= ~0x2000000;
            set_motion_hurt(g->action.h[1]);
            g->down_combo_cnt = 0;
            g->step = 4;
            break;
        }
        set_motion_hurt(g->action.h[1]);
        if (n == 2) {
            player_touch_down(g->flag, g->mot_kind);
            g->spd.x = g->spd.y = g->spd.z = 0;
            g->step = 3;
            break;
        }
        if (g->jump_off == -1) {
            g->step = 4;
            break;
        }
        g->step = 1;
    case 1:
        if (g->mot_coma < g->jump_off)
            break;
        g->spd.x = g->blow_spd.x;
        g->spd.y = g->blow_spd.y;
        g->spd.z = g->blow_spd.z;
        g->gravity = stage_gravity;
        player_take_off(g->flag, g->mot_kind);
        g->step = 2;
        break;
    case 2:
        player_hits_wall();
        if (g->flag & 0x20000000)
            break;
        g->mot_comaf = g->jump_land;
        g->mot_coma = g->jump_land;
        if (!(g->wall_stop & 2))
            g->pos.y = g->ypos_adjust;
        if (g->get_on != 0)
            g->was_down = 1;
        player_land_hurt();
        g->step = 4;
        break;
    case 3:
        player_hits_wall();
        if (g->mot_coma < g->jump_land)
            break;
        player_land_hurt();
        g->step = 4;
        break;
    case 4:
        if (g->mot_coma < g->motd_leng)
            break;
        if (g->mot_kind & 0x10000) {
            g->action.w = 0;
            g->flag &= ~0x8000000;
        } else {
            g->command_first.w = 0xB000000;
        }
        break;
    }
}
