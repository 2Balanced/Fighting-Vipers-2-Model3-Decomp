/* FUNC 0x3F874 0x624 */
/* RODATA 0xA14EC */
/* DATA 0x2748C0 */
#include "player.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char round_no, survival_mode;
extern signed char match_no;
extern float coma_step, stage_gravity;
extern int config_flags, game_flags;
extern char joint_memory_1[], joint_memory_2[], check_timer1[];
extern int cloth0_ptr, cloth1_ptr;
extern void stopwatch1_start(void), player_clear_give_way(void), player_load_chara(void), player_step(void);
extern void joint_load(char *);
extern void task_start(), cloth0(void), cloth1(void);
extern int stopwatch1_read();

extern unsigned short energy1[];
extern unsigned short energy2[];

unsigned short *config_energies[] = {energy1, energy2};

/* First call of the tasks "player0" and "player1": sets a fighter up for a round. */
void player(void)
{
    unsigned char bit;
    unsigned short n;
    int i;
    unsigned int j;
    float *a, *b, *c;
    HitPlace *p;

    stopwatch1_start();
    g = cur;
    g2 = g->enemy;
    g->routine = player_step;
    bit = 1 << g->no;
    if (round_no > 1 || (survival_mode == bit && match_no != 1))
        g->flag &= 0x803;
    else
        g->flag &= 1;
    g->command.b[0] = 0;
    g->command.b[1] = 0;
    g->command.s[1] = 0;
    g->action.b[0] = 0;
    g->action.b[1] = 0;
    g->action.s[1] = 0;
    g->command_first.b[0] = 0;
    g->command_first.b[1] = 0;
    g->command_first.s[1] = 0;
    g->command_later.b[0] = 0;
    g->command_later.b[1] = 0;
    g->command_later.s[1] = 0;
    g->mot_kind = 0;
    g->mot_kind2 = 0;
    g->xang = 0;
    g->zang = 0;
    g->taken_next = 0;
    g->next_hit_script_on = 0;
    g->gpos.y = 1.0f;
    g->en_dist = 2.0f;
    g->spd.x = 0;
    g->spd.y = 0;
    g->spd.z = 0;
    g->blow_spd.x = 0;
    g->blow_spd.y = 0;
    g->blow_spd.z = 0;
    g->acc.x = 0;
    g->acc.y = 0;
    g->acc.z = 0;
    g->target.x = 0;
    g->target.y = 0;
    g->target.z = 0;
    g->hurt_time = 0;
    g->atk_res = 0;
    g->attack_no = 0;
    g->dodged_no = 0;
    g->guarded_no = 0;
    g->attk_guard = 0;
    g->combo_cnt = 0;
    g->down_combo_cnt = 0;
    g->nage_combo_cnt = 0;
    g->event_hurts = 0;
    g->after_counter = 0;
    g->down_counter = 0;
    g->down_extra = 0;
    g->free_in = 0;
    g->history_no = 0;
    g->buttons = 0;
    g->w5DF0 = 0;
    g->run_wait = 0;
    g->step_back_wait = 0;
    g->combo_damage = 0;
    g->base_damage = 0;
    g->b1A87 = 0;
    g->s1A62 = 0;
    g->s1A64 = 0;
    g->b1A84 = 0;
    g->s1A66 = 0;
    g->s1A68 = 0;
    g->b1A85 = 0;
    g->old_down_counter = 0;
    g->taken_damage = 0;
    g->f5FE4 = 0;
    g->f5FE8 = 0;
    g->nagerenai = 0;
    g->b6058 = 0;
    g->action_time = 0;
    g->en_flag = 0;
    g->en_nage_flag = 0;
    g->en_tnge_flag = 0;
    g->land_time = 0;
    g->rise_presses = 0;
    g->step = 0;
    g->phase = 0;
    g->f170 = 0;
    g->f174 = 0;
    g->f178 = 0;
    g->f17C = 0;
    g->f180 = 0;
    g->f184 = 0;
    g->caught_motion = 0;
    g->reversal_end = 0;
    g->prev_frames_left = 0;
    g->land_lead = 0;
    g->later_frame = 0;
    g->air_time = 0;
    g->follow_kind = 0;
    g->b1BB = 0;
    g->wall_sound = 0;
    g->tested_motion = 0;
    g->wall_damage = 0;
    g->match_won = 0;
    g->mot_num = 0;
    g->old_flag = 0;
    g->old_mot_num = 0;
    g->prev_motd_follow2 = 0;
    g->prev_mot_kind = 0;
    g->old_mot_kind2 = 0;
    g->older_mot_kind = 0;
    g->older_mot_kind2 = 0;
    g->prev_motd_kind = 0;
    g->old_mot_coma = 0;
    g->old_mot_comaf = 0;
    g->last_mot_kind = 0;
    g->last_mot_kind2 = 0;
    g->last_motd_kind = 0;
    g->last_attk_guard = 0;
    g->last_let_go = 0;
    g->last_mot_coma = 0;
    g->last_mot_comaf = 0;
    g->last_motd_main = 0;
    g->last_attack_no = 0;
    g->last_guarded_no = 0;
    g->last_strength = 0;
    g->sankaku_stat = 0;
    g->sankaku_spd.x = 0;
    g->sankaku_spd.y = 0;
    g->sankaku_spd.z = 0;
    g->sankaku_pos.x = 0;
    g->sankaku_pos.y = 0;
    g->sankaku_pos.z = 0;
    g->sankaku_top.x = 0;
    g->sankaku_top.y = 0;
    g->sankaku_top.z = 0;
    g->sankaku_up = 0;
    g->sankaku_time = 0;
    g->sankaku_step = 0;
    g->jump_buttons = 0;
    g->control_flag = 0;
    g->let_go = 0;
    g->b236C = 0;
    g->f5FD8 = 0;
    g->f5FDC = 0;
    g->f5FE0 = 0;
    g->s603C = 0;
    g->old_history_no = 0;
    g->s6044 = 0;
    g->sign_number = 0;
    g->sEC4 = 0;
    g->free_kind = 0;
    g->was_down = 0;
    g->command_then = 0;
    g->leap_x = 0;
    g->leap_y = 0;
    g->w5FA8 = 0;
    g->s5FBA = 0;
    g->effect_bits = 0;
    g->effect_time = 0;
    g->piece_no = 0;
    g->burst_frame = 0;
    g->burst = 0;
    g->burst_pos.x = 0;
    g->burst_pos.y = 0;
    g->burst_pos.z = 0;
    g->ready_throws = 0;
    g->chance_on = 0;
    g->next_chance_on = 0;
    g->chance_time = 0;
    g->throw_chance = 0;
    g->f5E0C = 0;
    g->f5E10 = 0;
    g->recovery_kind = 0;
    g->ga_cnt = 0;
    g->ga_damage = 0;
    g->answer_wait2 = 0;
    g->answer_wait = 0;
    g->ypos_adjust = 0;
    g->turn_flag = 0;
    g->tire_flag = 0;
    g->wall_front = 0;
    g->wall_back = 0;
    g->wall_right = 0;
    g->wall_left = 0;
    g->throw_wall = 0;
    g->beside_ring = 0;
    g->eyes = 0;
    g->slow_frames = 0;
    coma_step = 1.0f;
    g->old_spd.x = 0;
    g->old_spd.y = 0;
    g->old_spd.z = 0;
    g->gravity = stage_gravity;
    g->message = 0;
    g->parts_on_ring = 0x4217;
    g->parts_on_ground = 0;
    g->parts_on = 0x4217;
    g->old_parts_on = 0x4217;
    g->parts_below = 0;
    g->on_ring = 0x1830;
    g->on_ground = 0;
    g->get_on = 0x1830;
    g->old_get_on = 0x1830;
    g->below_floor = 0;
    g->kao_model = -1;
    g->left_hand = -1;
    g->right_hand = -1;
    player_clear_give_way();
    for (i = 0; i < 15; i++)
        g->taken_moves[i] = 0;
    if (config_flags & 0x100)
        n = g->energy_max = *config_energies[g->no];
    else
        n = g->energy_max;
    if (game_flags & 0x8000000)
        n = 0xF;
    if (match_no == 1 || survival_mode != 1 << g->no)
        g->start_energy = g->energy = n;
    player_load_chara();
    g->points = g->points1;
    g->old_points = g->points2;
    g->coli_points = g->points3;
    g->coli_old_points = g->points4;
    g->mid_points = g->points5;
    g->old_mid_points = g->points6;
    g->gyang = g->last_yang = g->last_gyang = g->last_act_yang = g->act_yang = g->en_dir_yang = g->jump_yang = g->yang;
    g->gpos.x = g->old_pos.x = g->old_gpos.x = g->old_origin.x = g->pos.x;
    g->gpos.y = g->old_pos.y = g->old_gpos.y = g->old_origin.y = g->pos.y;
    g->gpos.z = g->old_pos.z = g->old_gpos.z = g->old_origin.z = g->pos.z;
    a = g->ball_scale;
    b = g->ball_ground;
    c = g->ball_radius;
    p = g->places;
    for (j = 0; j < 32; j++, p++) {
        if (j < g->ball_count) {
            *a++ = 1.0f;
            *b++ = p->radius;
            *c++ = p->radius;
        } else {
            *a++ = 0;
            *b++ = 0;
            *c++ = 0;
        }
    }
    if (g->no == 0) {
        joint_load(joint_memory_1);
        task_start(cloth0_ptr, cloth0);
    } else {
        joint_load(joint_memory_2);
        task_start(cloth1_ptr, cloth1);
    }
    stopwatch1_read(check_timer1);
    stopwatch1_start();
}
