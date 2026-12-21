/* FUNC 0x4D240 0x32C */
/* RODATA 0xA1D50 */
#include "player.h"
#include "stage.h"

register Player *g asm("r14");

extern float stage_gravity;
extern Stage *cur_stage;
extern int set_motion_hurt(unsigned short);
extern void player_take_off(int, int);
extern void player_take_damage(short);
extern int frames_to_land(float);
extern void note_sound_for_replay(int), sound_play_game(int), play_char_sound_noted(int);

/* Action 44 (KABEHIT): has hit a wall and falls down from it. */
void act_wall_hit(void)
{
    float v;
    short t, d;
    unsigned char st = g->step;
    int w;

    switch (st) {
    case 0:
        set_motion_hurt(g->action.h[1]);
        g->flag |= 0x8000000;
        g->gravity = stage_gravity;
        g->spd.x = g->spd.z = 0;
        if (g->spd.y == 0) {
            g->spd.y = 0.08f;
        } else {
            v = g->spd.y;
            v = v / 2.0f + g->blow_spd.y / 4.0f;
            if (v < -0.15)
                v = -0.15f;
            else if (v > 0.15)
                v = 0.15f;
            if (g->combo_cnt == 2 && v > 0.1)
                v = 0.1f;
            if (g->combo_cnt == 3 && v > 0.03)
                v = 0.03f;
            if (g->combo_cnt > 3 && v > 0.0)
                v = 0;
            g->spd.y = v;
        }
        player_take_off(g->flag, g->mot_kind);
        t = frames_to_land(g->land_height);
        t = t <= g->jump_hold ? g->jump_hold - t : 1;
        d = g->wall_damage;
        g->mot_coma = t;
        g->mot_comaf = t;
        g->mot_kind &= ~0x1000000;
        if (d != 0) {
            player_take_damage(d);
            g->down_counter = 0;
            g->taken_damage = 0;
        } else {
            d = g->taken_damage;
            d >>= 1;
            if (d >= g->energy)
                d = g->energy - 1;
            if (d >= 0x1F)
                d = 0x1E;
            g->down_counter = d + (d >> 1);
            if (d != 0 && g->combo_cnt == 1)
                player_take_damage(d);
        }
        w = g->wall_sound;
        if (w == 0)
            w = *cur_stage->sounds;
        note_sound_for_replay(w);
        sound_play_game(w);
        g->step++;
    case 1:
        if (g->mot_coma < g->jump_land)
            break;
        play_char_sound_noted(0);
        g->down_combo_cnt = 0;
        g->step++;
    case 2:
        if (g->mot_coma < g->motd_follow2)
            break;
        if (g->motd_kind & 0x20000) {
            g->command_first.w = 0xB000000;
        } else {
            g->flag &= ~0x8000000;
            g->command_first.w = 0x1000000;
        }
        break;
    }
}
