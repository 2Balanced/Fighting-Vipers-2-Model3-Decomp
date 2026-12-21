/* FUNC 0x40134 0x3A4 */
/* RODATA 0xA1508 */
#include "player.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int debug_switches;
extern float coma_step;
extern unsigned char board_switches;
extern int check_timer1[];
extern float cos_angle(int), sin_angle(int);
extern int stopwatch1_read();
extern void stopwatch1_start(void), players_save_last_frame(void), players_decide(void),
    player_save_last_frame(void), player_set_ground(void), player_jump_attack_hit(void),
    player_jump_frames(void), player_start_action(void), player_run_action(void), player_follow_up(void),
    player_run_motion(void),
    player_move_step(void), player_turn_to_foe(void), armor_pieces_step(void), player_shed_armor(void),
    player_after_move(void), player_slide(void), player_make_pose(void);
extern void transform_32_points(void *, void *);

/* One frame of a fighter. */
void player_step(void)
{
    unsigned int w;
    short n;
    void *t;

    g = cur;
    g2 = g->enemy;
    if (!(debug_switches & 0x4000000)) {
        g->flag |= 0x10000;
        g->gyang_sin = sin_angle((unsigned short)g->gyang);
        g->gyang_cos = cos_angle((unsigned short)g->gyang);
        if (g->no == 0) {
            players_save_last_frame();
            if (g2->flag & 1)
                players_decide();
        } else if (!(g2->flag & 1)) {
            player_save_last_frame();
        }
        if (g->action.b[0] != 7)
            g->action_arg = 0;
        g->mot_comaf += coma_step;
        g->mot_coma = g->mot_comaf;
        if (g->slow_frames > 0) {
            g->mot_comaf = g->mot_comaf - 0.8;
            g->slow_frames--;
            g->mot_coma = g->mot_comaf;
        }
        if (g->mot_coma == g->last_mot_coma)
            g->flag &= ~0x10000;
        w = g->flag;
        w &= ~0x80102000;
        g->atk_res &= ~0xE000;
        if ((w & 0x1010000) == 0x1010000) {
            g->action_time++;
            if (g->motd_leng <= g->mot_coma) {
                w |= 0x80000000;
                if (g->next_move == 0)
                    w |= 0x2000;
            }
            n = g->run_wait;
            n--;
            if (n > 0)
                g->run_wait = n;
            else
                g->run_wait = 0;
            n = g->step_back_wait;
            n--;
            if (n > 0)
                g->step_back_wait = n;
            else
                g->step_back_wait = 0;
            if (g->sankaku_time != 0)
                g->sankaku_time--;
            if (g->nagerenai != 0)
                g->nagerenai--;
            if (g->answer_wait2 != 0)
                g->answer_wait2--;
            if (g->answer_wait != 0)
                g->answer_wait--;
        }
        g->flag = w;
        stopwatch1_read(&check_timer1[1]);
        stopwatch1_start();
        player_set_ground();
        player_jump_attack_hit();
        player_jump_frames();
        player_start_action();
        player_run_action();
        player_follow_up();
        stopwatch1_read(&check_timer1[2]);
        stopwatch1_start();
        player_run_motion();
        stopwatch1_read(&check_timer1[3]);
        stopwatch1_start();
        player_move_step();
        stopwatch1_read(&check_timer1[4]);
        stopwatch1_start();
        player_turn_to_foe();
        stopwatch1_read(&check_timer1[5]);
        stopwatch1_start();
        armor_pieces_step();
        stopwatch1_read(&check_timer1[6]);
        stopwatch1_start();
        player_shed_armor();
        stopwatch1_read(&check_timer1[7]);
        stopwatch1_start();
        player_after_move();
        stopwatch1_read(&check_timer1[8]);
        stopwatch1_start();
        player_slide();
        stopwatch1_read(&check_timer1[9]);
        stopwatch1_start();
        if (!(board_switches & 0x20))
            player_make_pose();
    }
    if (board_switches & 0x20)
        player_make_pose();
    stopwatch1_read(&check_timer1[14]);
    stopwatch1_start();
    t = g->points;
    g->points = g->old_points;
    g->old_points = t;
    transform_32_points(g->mtx[0], g->points);
    transform_32_points(g->mtx[1], g->mid_points);
    stopwatch1_read(&check_timer1[15]);
    stopwatch1_start();
    g->flag |= 0x1000000;
}
