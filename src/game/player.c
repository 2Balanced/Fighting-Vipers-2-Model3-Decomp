/* FUNC 0x3F858 0x537C */
/* RODATA 0xA13D8 */
/* DATA 0x274750 */

/* The fighters: their tasks, and the commands and events of their moves */

#include "move.h"
#include "player.h"
#include "moves.h"
#include "book.h"
#include "skeleton.h"
#include "camera.h"
#include "coli.h"

register Player *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* How a fighter turns

   player_turn_by_rule turns a fighter to the opponent, or to another direction, in one of ten
   ways. Angles count 65,536 to a full turn. */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

typedef struct {
    float lo, hi;
} Range;

typedef struct {
    unsigned int f0 : 3;
    unsigned int mirror : 1;       /* 0x10000000 */
    unsigned int f4 : 28;
    char pad4[12];
} Cfg;                             /* 0x10 */

extern int CROM_MOTION_COUNT, config_flags, game_flags, cloth0_ptr, cloth1_ptr, key_pool, frame_count;
extern int cry_sounds[][16], cry_sounds_asia[][16], voice_offset_2p[], game_timer, dma_time;
extern int tex_exec_count, lzss_max_comp, dma_vwait, dma_miss, lzss_miss, check_timer1[], main_mode_mask;
extern unsigned char round_no, survival_mode, load_for_demo, smooth_wait, raxel_guitar_2[], board_switches;
extern unsigned char country, D_7AC38[], attk_unit_limbs[], attk_unit_mirrored[], loaded_charas[];
extern unsigned char loaded_colors[], stage_no, zanzou_unit, text_layer[];
extern signed char match_no;
extern float coma_step, stage_gravity, scratch_vec[2], stage_x, stage_h, wal_gu_gen;
extern char joint_memory_1[], joint_memory_2[], *key_pool_used;
extern unsigned short energy1[], energy2[], *config_energies[];
extern PartModel charlie_no_logo[], raxel_other_guitar[];
extern Settings bookkeep_assignment;
extern void (*event_routines[])(int, int, Event **);
extern Camera *camera_ptr;
extern short revise_limit, zanzou_end;
extern Range attk_factor_limits[];
extern Player **player_place_objects[], **player_load_objects[], *player0_ptr[], *player1_ptr[];
extern Coli *coli_ptr;
extern struct { char *name[0x200]; } *motion_names;
extern MotionData CROM_MOTIONS[];
extern Chara *chara_records[];
extern unsigned int debug_switches, sub_mode_mask;
extern MoveHead *moves[];

extern void stopwatch1_start(void);
extern void player_clear_give_way(void);
extern void joint_load(char *);
extern void task_start();
extern void cloth0(void);
extern void cloth1(void);
extern int stopwatch1_read();
extern void skeleton_build(int, int, Node *, int);
extern void skeleton_set_parents(Node *, Node *);
extern void player_make_stances(void);
extern void player_set_armor_values(void);
extern void fill_word_block(void *, int, int);
extern void copy_word_block(void *, void *, int);
extern void player_start_action(void);
extern void player_run_action(void);
extern void player_move_step(void);
extern void armor_pieces_step(void);
extern void player_shed_armor(void);
extern void player_make_pose(void);
extern void transform_32_points(void *, void *);
extern void motion_get_origin(void *, float);
extern void rotate_2d_to(float, float, unsigned short, Vec2 *);
extern void play_char_sound(int);
extern void play_stage_hit_sound(void);
extern void sound_play_game(int);
extern int store_three_floats(void);
extern void player_start_motion(void);
extern void player_clear_trails(void);
extern unsigned short attack_hit_table_lookup(int);
extern void texture_load(int, int, int, int);
extern void texture_queue_clear();
extern unsigned char random_hash(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern float cos_angle(int);
extern void rotate_2d_to_scratch(int, float, float);
extern float sin_angle(int);
extern void trail_start(int, int, char *, char *);

void player_load_chara(void);
void player_step(void);
void player_set_models(Chara *);
void players_save_last_frame(void);
void players_decide(void);
void player_save_last_frame(void);
void player_set_ground(void);
void player_jump_attack_hit(void);
void player_jump_frames(void);
void player_follow_up(void);
void player_run_motion(void);
void player_turn_to_foe(void);
void player_after_move(void);
void player_slide(void);
void player_take_request(void);
void players_match_throws(void);
void player_take_off(int, int);
Choice *find_follow_up(unsigned char type);
void run_events(short);
void event_end();
void event_flip_mirror();
void event_lie_down();
void event_status();
void event_no_status();
void event_flip_status();
void event_hurt();
void event_unused_10();
void event_next_on_buttons();
void event_unused_12();
void event_no_status_foe();
void event_turning();
void event_face();
void event_hand();
void event_down_time();
void event_unused_19();
void event_unused_20();
void event_turn();
void event_unused_22();
void event_run_to_foe();
void event_stop();
void event_status2();
void event_no_status2();
void event_unused_27();
void event_unused_28();
void event_unused_29();
void event_unused_30();
void event_turn_round_body();
void event_down_extra();
void event_unused_33();
void event_unused_34();
void event_effect();
void event_unused_36();
void event_part_effect();
void event_unused_38();
void event_weapon();
void event_wall_hit();
void event_wall_jump();
void event_unused_42();
void event_flag();
void event_no_flag();
void event_part_effects();
void event_turn_flag();
void event_no_turn_flag();
void event_trail();
void event_wheels();
void event_no_wheels();
void event_recover();
void player_turn_by_rule(signed char);
void player_end_blink(void);
void start_move(short);
unsigned char *find_move_command(unsigned short a, unsigned char b);
AnswerCmd *move_answer(AnswerCmd *p);
AttackCmd *move_attack(AttackCmd *p);
MoveCmd *move_attack_size(MoveCmd *p);
BlowCmd *move_blow_kind(BlowCmd *r);
FallCmd *move_break_fall(FallCmd *c);
CancelCmd *move_cancel(CancelCmd *p);
Choice *move_choice(Choice *c);
DistanceCmd *move_damage_by_distance(DistanceCmd *p);
HoldCmd *move_damage_by_hold(HoldCmd *p);
int move_events(MoveCmd *c);
FramesCmd *move_frames(FramesCmd *p);
JumpCmd *move_jump(JumpCmd *s);
LandCmd *move_lands_at(LandCmd *p);
LeapCmd *move_leap(LeapCmd *s);
MashCmd *move_mash(MashCmd *c);
MoveCmd *move_next(MoveCmd *c);
ReversalCmd *move_reversal(ReversalCmd *p);
MoveCmd *move_rise_cancel(MoveCmd *p);
int move_stop(void);
ThrowCmd *move_throw(ThrowCmd *c);
char *move_throw_offset(char *p);
char *move_throw_on_hit(char *p);
MoveCmd *move_turned(MoveCmd *r);
char *move_unused_15(char *p);
char *move_unused_16(char *p);
char *move_unused_17(char *p);
char *move_unused_23(char *p);
char *move_unused_25(char *p);
MoveCmd *move_weapon_motion(MoveCmd *s);
void player_blink(void);
void player_set_hand(int unused, HandPose *cfg, short *tbl, int *out);
void player_set_hands(void);
void player_set_head(Chara *p);
void player_start_throw(unsigned char *p);
void player_take_damage(short d);
int set_motion(unsigned short x);
int set_motion_kind(unsigned char kind, unsigned short no);

/* How much larger the balls of the part that strikes become (attk_scale), by the second byte of the
   command. */
const float attk_scales[] = {1.0, 1.2, 1.5, 0.8, 0.5};

/* How many bytes each command in the data of a motion takes (motion_commands has their
   routines). The search ends at command 0 or 8. */
const unsigned char move_command_sizes[] = {
    12, 4, 8, 24, 20, 8, 8, 4, 4, 16, 8, 12, 4, 4, 16, 4, 4, 8, 12, 16, 8, 4, 4, 8, 12, 8, 4,
    0,
};

/* The ten ways: the most it turns in a frame, the largest difference, and what happens beyond
   that: 0 the fighter turns the back, 1 it does not turn, 2 there is no limit. */
const TurnRule turn_rules[] = {
    {910, 24570},
    {364, 10920, 1},
    {728, 10920, 1},
    {910, 24570},
    {910, 16380},
    {3640, 32767, 2},
    {2730, 32767, 2},
    {2730, 32767, 2},
    {1820, 24570},
    {1820, 32767, 2},
};

/* Not used: the same numbers as in wall_jumps (action.c). */
const WallJump wall_jumps_2[] = {
    {1.0, 0, 1226 /* TA_JUMP_SAN */},
    {1.3, 0, 1226 /* TA_JUMP_SAN */},
    {0.2, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, 10, 1226 /* TA_JUMP_SAN */},
    {1.3, 10, 1226 /* TA_JUMP_SAN */},
    {0.2, 10, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, -1, 1226 /* TA_JUMP_SAN */},
    {1.3, -1, 1226 /* TA_JUMP_SAN */},
    {0.2, -1, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
};

/* The nearest of the four directions, by the upper four bits of an angle. */
const signed char nearest_quarter[] = {0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 0, 0};

/* The four directions as angles. */
const unsigned short quarter_yangs[] = {0, 16384, 32768, 49152};

const short grace_hand_film[] = {5094, 5095, 5096, 5089, 5090, 5091, 5092, 5097};

/* Puts the two fighters' records into r14 and r15 and tells each its opponent. */
void players_init(void)
{
    g = (*(Player **)&player0_ptr);
    g2 = (*(Player **)&player1_ptr);
    g->enemy = g2;
    g2->enemy = g;
}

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

/* Takes over what the data of the chosen character says: motions, models, joints, weight. */
void player_load_chara(void)
{
    Chara *p;
    PartModel *d, *s;
    int a, b;

    p = chara_records[g->chara];
    g->chara_data = p;
    g->moves = p->moves;
    g->jump_reach = p->jump_reach;
    g->own_gravity = p->gravity * stage_gravity;
    g->recovery_frame = p->recovery_frame;
    g->places = (int)p->places;
    g->ball_count = p->ball_count;
    g->texture_no = ((unsigned char *)&p->textures[g->color])[1];
    g->more_texture_no = ((unsigned char *)&p->more_textures[g->color])[1];
    g->ypos_adjust = p->ypos_adjust;
    g->pos.y += p->ypos_adjust;
    g->ball_mask = -0x10;
    g->throw_dist = 1.4f;
    g->throw_dist_low = 1.5f;
    g->throw_dist_back = 1.3f;
    g->f168 = 1.8f;
    g->b5D52 = 1;
    key_pool_used = ((char *)&g->keys_used);
    key_pool = (int)g->keys;
    g->joints = (int)p->joints;
    a = (int)p->joints;
    b = a + 0x7BC;
    skeleton_build(0, 0x40, g->nodes, a);
    skeleton_build(0x21, 2, g->weapon_nodes, b);
    skeleton_set_parents(g->nodes, 0);
    skeleton_set_parents(g->weapon_nodes, 0);
    if (load_for_demo == 0)
        player_make_stances();
    smooth_wait = 0xA;
    player_set_armor_values();
    player_set_models(p);
    g->chest_model = p->chest_model;
    g->in_film = 0;
    d = g->worn;
    s = p->parts;
    if (g->chara == 0xA && (bookkeep_assignment.bike_logo == 0 || bookkeep_assignment.country != 0))
        s = charlie_no_logo;
    else if (g->chara == 2 && raxel_guitar_2[g->no] != 0)
        s = raxel_other_guitar;
    fill_word_block(d, 0x58, -1);
    if (s != (PartModel *)-1) {
        while (s->worn >= 0) {
            copy_word_block(d, s, 0xB);
            s++;
            d++;
        }
        g->s5FBC = s->b13;
    } else {
        g->s5FBC = 0;
    }
    if (load_for_demo == 0) {
        g->flag |= 0x400;
        set_motion(g->moves->stand);
    }
}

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

/* Keeps the values of this frame for both fighters. */
void players_save_last_frame(void)
{
    Player *t;

    t = g;
    player_save_last_frame();
    g = g2;
    g2 = t;
    player_save_last_frame();
    g2 = g;
    g = t;
}

/* Keeps the values of this frame of one fighter for the next one. */
void player_save_last_frame(void)
{
    g->old_flag = g->flag;
    g->older_mot_kind = g->last_mot_kind;
    g->older_mot_kind2 = g->old_mot_kind2;
    g->old_mot_kind2 = g->mot_kind2;
    g->old_down_counter = g->down_counter;
    g->old_mot_num = g->mot_num;
    g->old_mot_coma = g->mot_coma;
    g->old_mot_comaf = g->mot_comaf;
    g->old_spd.x = g->spd.x;
    g->old_spd.y = g->spd.y;
    g->old_spd.z = g->spd.z;
    g->old_pos.x = g->pos.x;
    g->old_pos.y = g->pos.y;
    g->old_pos.z = g->pos.z;
    g->old_gpos.x = g->gpos.x;
    g->old_gpos.y = g->gpos.y;
    g->old_gpos.z = g->gpos.z;
    g->old_origin.x = g->mot_origin.x;
    g->old_origin.y = g->mot_origin.y;
    g->old_origin.z = g->mot_origin.z;
    g->last_mot_kind = g->mot_kind;
    g->last_mot_kind2 = g->mot_kind2;
    g->last_motd_kind = g->motd_kind;
    g->last_flag = g->flag;
    g->last_en_flag = g->en_flag;
    g->last_attk_guard = g->attk_guard;
    g->last_mot_coma = g->mot_coma;
    g->last_mot_comaf = g->mot_comaf;
    g->last_motd_main = g->motd_main;
    g->last_attack_no = g->attack_no;
    g->last_yang = g->yang;
    g->last_gyang = g->gyang;
    g->last_act_yang = g->act_yang;
    g->last_action.w = g->action.w;
    g->last_strength = g->strength;
    g->old_buttons = g->buttons;
}

/* Both fighters take up the commands that wait for them; then the throws between them are settled.
   The globals are set again after the last call (a call may change them): those two copies are what
   the bytes have. */
void players_decide(void)
{
    Player *a = g;
    Player *b = g2;

    player_take_request();
    g = b;
    player_take_request();
    g = a;
    players_match_throws();
    g = a;
    g->command_first.w = 0;
    g2 = b;
    g2->command_first.w = 0;
}

/* Settles what happens when one of the two asks for a throw or anything else that takes both, and
   gives the other one the second part. */
void players_match_throws(void)
{
    Player *p = g, *q = g2;
    unsigned char a, b;

    if (g->command_first.b[0] == 0xC)
        return;
    if (g2->command_first.b[0] == 0xC)
        return;
    a = g->command.b[0];
    b = g2->command.b[0];
    if (g->action.b[0] == 0x29 || g2->action.b[0] == 0x29) {
        unsigned char c = g->command.b[3], d = g2->command.b[3];

        if (c != 0 && (a == 0 || a == 0x2B)) {
            switch (b) {
            case 0xC:
            case 0x1E:
            case 0x29:
            case 0x2D:
                break;
            default:
                g->flag &= ~0x8000000;
                g2->flag &= ~0x8000000;
                g->mot_kind &= 0x5FFFFFFF;
                g2->mot_kind &= 0x5FFFFFFF;
                if (g2->command.w == 0)
                    g2->command.w = 0x1000000;
                return;
            }
        }
        if (d != 0 && (b == 0 || b == 0x2B)) {
            switch (a) {
            case 0xC:
            case 0x1E:
            case 0x29:
            case 0x2D:
                break;
            default:
                g->flag &= ~0x8000000;
                g2->flag &= ~0x8000000;
                g->mot_kind &= 0x5FFFFFFF;
                g2->mot_kind &= 0x5FFFFFFF;
                if (g->command.w == 0)
                    g->command.w = 0x1000000;
                return;
            }
        }
        if ((g->action.b[0] == 0x29 || g->action.b[0] == 0x2A) && !(g2->action.b[0] == 0x29 || g2->action.b[0] == 0x2A)) {
            g->action.w = 0;
            g->flag &= ~0x8000000;
            g->mot_kind &= 0x5FFFFFFF;
        }
        if ((g2->action.b[0] == 0x29 || g2->action.b[0] == 0x2A) && !(g->action.b[0] == 0x29 || g->action.b[0] == 0x2A)) {
            g2->action.w = 0;
            g2->flag &= ~0x8000000;
            g2->mot_kind &= 0x5FFFFFFF;
        }
    }
    if (a == 0x2D || b == 0x2D) {
        if (a != 0x2D) {
            g = q;
            g2 = p;
        }
        g->flag |= 0x8000000;
        g2->command.b[0] = 0x2E;
        g2->cancel_back = g->cancel_back;
        return;
    }
    if (a == 0x1A || b == 0x1A) {
        unsigned char c, d;

        if (a != 0x1A) {
            g = q;
            g2 = p;
        }
        c = g2->command.b[0];
        d = g2->action.b[0];
        if (c == 0x16 || c == 0x14 || d == 0x16 || d == 0x14) {
            g2->command.w = 0x1000000;
            g2->mot_kind &= 0x7FFFFFFF;
            return;
        }
        g = p;
        g2 = q;
    }
    if (a == 0x16 || b == 0x16) {
        int w, t, u, v;
        short n;

        if (a != 0x16) {
            g = q;
            g2 = p;
        }
        w = g->flag;
        t = g->mot_kind;
        u = g2->flag;
        w = (w & ~0x2000000) | (u & 0x2000000);
        w = (w & ~0x200000) | (u & 0x200000);
        v = g2->mot_kind;
        g->flag = w;
        t = (t & ~0x400) | (v & 0x400);
        g->mot_kind = t;
        set_motion(g->command.h[1]);
        g->caught_motion = g2->mot_num;
        n = g2->motd_main - g->reversal_rest;
        g->reversal_end = n;
        n--;
        if (n > g2->mot_coma) {
            g2->command.w = g->attk_bits + 0xD000000;
            return;
        }
        g2->command_later.w = g->attk_bits + 0xD000000;
        g = p;
        g2 = q;
    }
    if (a == 0x17 || b == 0x17) {
        MoveList *c;
        ThrowCmd *r;

        if (a != 0x17) {
            g = q;
            g2 = p;
        }
        c = g->moves;
        if (g2->answer_flags & 0x8000000)
            g->yang = -g->en_dir_yang;
        else
            g->yang = g->en_dir_yang;
        g2->yang = g2->en_dir_yang;
        g->mov_yang = 0;
        g2->mov_yang = 0;
        g->mot_kind &= ~0x2000000;
        g2->mot_kind &= ~0x2000000;
        if (g2->answer_flags & 0x40000000) {
            r = find_move_command(g->command.h[1] & 0x1FFF, 5);
            if (r == 0)
                return;
            if (g2->answer_flags & 0x10000000) {
                g->command.b[0] = 0x29;
                g2->command.w = r->foe_move + 0x2A000000;
            } else {
                g->command.b[0] = 0xC;
                g2->command.w = r->foe_move + 0xD000000;
            }
            player_start_throw(r);
            return;
        } else {
            r = find_move_command(c->catch[0], 5);
            if (r == 0)
                return;
            g->command.w = c->catch[0] + 0x29000000;
            g2->command.w = r->foe_move + 0x2A000000;
        }
        player_start_throw(r);
        return;
    }
    if (a == 0x26 || b == 0x26) {
        ThrowCmd *r;

        if (a == 0x26 && b == 0x26) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x26) {
            g = q;
            g2 = p;
        }
        if (g2->mot_kind & 0x8000000) {
            g->command.w = 0;
            return;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0x27;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
        return;
    }
    if (a == 0x22 || b == 0x22) {
        ThrowCmd *r;

        if (a == 0x22 && b == 0x22) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x22) {
            g = q;
            g2 = p;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0x25;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move + 0x4000;
        g2->gravity = g->gravity;
        if (!(g2->mot_kind & 0x80000)) {
            Player *t = g;

            g = g2;
            g2 = t;
            player_take_off(g->flag, g->mot_kind);
            g2 = g;
            g = t;
            g2->mot_kind |= 0x80000;
        }
        player_start_throw(r);
        return;
    }
    if (a == 0x29 || b == 0x29) {
        ThrowCmd *r;

        if (a == 0x29 && b == 0x29) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x29) {
            g = q;
            g2 = p;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0x2A;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
        return;
    }
    if (a == 0x1E || b == 0x1E) {
        ThrowCmd *r;

        if (a == 0x1E && b == 0x1E) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x1E) {
            g = q;
            g2 = p;
        }
        if (g2->mot_kind & 0x8000000) {
            g->command.w = 0;
            return;
        }
        if (g2->flag & 0x4000000) {
            g->command.w = 0x1000000;
            g->mot_kind &= 0x7FFFFFFF;
            return;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0xD;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
        return;
    }
    if (a == 0xC || b == 0xC) {
        ThrowCmd *r;

        if (a == 0xC && b == 0xC) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0xC) {
            g = q;
            g2 = p;
        }
        if (g2->mot_kind & 0x8000000) {
            g->command.w = 0;
            return;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0xD;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
    }
}

/* Sets both fighters up for a throw: messages, counters and the angles at the wall. */
void player_start_throw(unsigned char *p)
{
    int w = g->command.w;
    int f = g->mot_kind;
    int v, u, t, v2;
    signed char a, b;

    g->throwing = 1;
    g2->motd_damage = p[1];
    g2->message = 0;
    if (w & 0x400000)
        g->message = 7;
    else
        g->message = 5;
    if (g2->motd_kind < 0) {
        if (w & 0x400000)
            g->message = 8;
        else
            g->message = 6;
    }
    if (!(f & 0x1000)) {
        if (g2->combo_damage == 0 && !(g->mot_kind & 0x2000)) {
            g2->nage_combo_cnt = 0;
        } else {
            g2->nage_combo_cnt++;
            g->message = 9;
        }
    } else {
        g2->nage_combo_cnt = 1;
        g2->message = 10;
        g->message = 0;
    }
    if (g->command.w & 0xC0000) {
        g->flag &= 0xFDDFFFFF;
        g2->flag &= 0xFDDFFFFF;
        g->mot_kind &= ~0x400;
        g2->mot_kind &= ~0x400;
    } else {
        w = g->flag;
        t = g->mot_kind;
        u = g2->flag;
        w &= ~0x2000000;
        w |= u & 0x2000000;
        w &= ~0x200000;
        w |= u & 0x200000;
        v2 = g2->mot_kind;
        g->flag = w;
        t = (t & ~0x400) | (v2 & 0x400);
        g->mot_kind = t;
    }
    if (g->mot_kind & 0x3000)
        return;
    if (g2->mot_kind & 0x3000)
        return;
    if (g->mot_kind2 & 0xC0000)
        return;
    if (g2->mot_kind2 & 0xC0000)
        return;
    v = g->command.w;
    b = nearest_quarter[(unsigned short)g->gyang >> 12];
    a = b;
    if (!(v & 0x800000))
        b += 2;
    if (v & 0x80000)
        b -= 1;
    else if (v & 0x40000)
        b += 1;
    g->throw_wall = a;
    g->to_walls[0].x = g->to_walls[1].y = g->to_walls[2].x = g->to_walls[3].y = 0;
    g->to_walls[0].y = -g->remain[0];
    g->to_walls[1].x = g->remain[1];
    g->to_walls[2].y = g->remain[2];
    g->to_walls[3].x = -g->remain[3];
    g->yang = quarter_yangs[a];
    g2->yang = quarter_yangs[b & 3];
    g->mov_yang = 0;
    g2->mov_yang = 0;
    g->mot_kind &= ~0x2000000;
    g2->mot_kind &= ~0x2000000;
}

/* Takes over the action that waits in command_first or command_later, or drops the request if the
   fighter can't act. */
void player_take_request(void)
{
    int a = g->command_first.w;
    int b = g->command.w;
    int c = g->command_later.w;
    unsigned char k;

    if (a != 0) {
        g->command.w = a;
        g->command_later.w = 0;
        return;
    }
    if (c != 0 && g->mot_coma >= g->later_frame) {
        g->command.w = c;
        g->command_later.w = a;
        g->later_frame = 0;
        return;
    }
    k = g->command.b[0];
    switch (k) {
    case 0x17:
        g->command_later.w = b;
        g->command.w = 0;
        g->later_frame = g->answer_frame - 1;
        return;
    case 0x1B:
        g->mot_comaf += 3.0;
        g->command.w = 0;
        g->mot_coma += 3;
        return;
    default:
        if (g->flag & 0x8000000) {
            if (k != 0xB && k != 0x1D) {
                if (g->action.b[0] != 0x29 && g->action.b[0] != 0x2A) {
                    g->command.w = 0;
                    return;
                }
            }
        }
        if (b == 0)
            g->command_later.w = b;
    }
}

/* Looks in the data of move a for command b. Returns its place, or 0. */
unsigned char *find_move_command(unsigned short a, unsigned char b)
{
    unsigned int i = (a - 1) & 0x1FFF;
    unsigned char *p;
    unsigned char c;

    if (i >= (unsigned short)CROM_MOTION_COUNT)
        return 0;
    p = (unsigned char *)moves[i];
    p += sizeof(MoveHead);
    for (;;) {
        c = *p;
        if (c == b)
            return p;
        if (c == 0 || c == 8)
            return 0;
        p += move_command_sizes[c];
    }
}

/* Holds the motion of a jump at its frames for taking off and landing until the fighter is
   there. */
void player_jump_frames(void)
{
    int f = g->flag;
    int t = g->mot_coma;
    short e = g->jump_land;
    short u = t;

    if ((f & 0x10040000) == 0x40000) {
        if (t < e) {
            g->mot_comaf = e;
            g->mot_coma = e;
            g->mot_kind |= 0x1000000;
        }
    } else if (f & 0x20000000) {
        if (g->spd.y < 0) {
            f &= ~0x10000000;
            g->flag = f;
        }
        e++;
        e -= g->land_time;
        if (e > 0) {
            if (u < e)
                return;
        }
        if (g->mot_coma > g->jump_hold) {
            g->mot_comaf = g->jump_hold;
            g->mot_coma = g->mot_comaf;
        }
    }
}

/* Starts the move that follows on this one when its frame has come. */
void player_follow_up(void)
{
    unsigned char t;
    short v, now, lim;
    Choice *e;

    t = g->follow_kind;
    v = 0;
    switch (t) {
    case 0x1F:
        v = g->follow_move;
        break;
    case 6:
        now = g->mot_coma;
        lim = g->mash_first;
        if (now >= lim) {
            v = g->mash_move;
            lim = g->mash_last;
            g->mash_move = 0;
            g->mash_first = 0;
            g->mash_last = 0;
            if (now > lim)
                v = 0;
        }
        break;
    default:
        e = find_follow_up(t);
        if (e) {
            now = g->mot_coma;
            lim = e->frame;
            if (now >= lim) {
                v = e->move;
                if (t != 2)
                    g->script = 0;
            }
        } else
            g->follow_kind = 0;
        break;
    }
    if (v)
        set_motion(v);
}

/* One frame of the running motion: goes on with the next move at its end, finds where the body is,
   goes through the phases of the move and runs its events. */
void player_run_motion(void)
{
    Vec2 v;
    unsigned int f, h;
    int m;
    short t;
    unsigned char st;
    float x, z;

    if (g->mot_coma > g->motd_leng) {
        unsigned short n = g->next_move;

        if (n == 0) {
            g->mot_kind &= 0x7FFFFFFF;
            g->mot_kind &= ~0x80000;
            return;
        }
        if (n == 0x7FFF) {
            g->mot_coma = 1;
            g->next_event = g->events;
            g->mot_comaf = 1.0f;
        } else {
            g->script = 0;
            set_motion(n);
        }
    }
    motion_get_origin(g->nodes, g->mot_comaf * (1.0 / 30.0));
    st = g->phase;
    f = g->mot_kind;
    t = g->mot_coma;
    switch (st) {
    case 1:
        if (t < g->motd_main)
            break;
        f &= ~0x40000000;
        g->phase = ++st;
    case 2:
        if (t < g->motd_follow1)
            break;
        if (f & 0x2000)
            f &= ~0x800000;
        else
            f &= ~0x808000;
        f |= 0x20000000;
        g->phase = ++st;
        g->chance_on = 0;
        g->hit_script_on = 0;
    case 3:
        if ((f & 0x8080000) && g->free_frame > 0) {
            if (t >= g->free_frame)
                f &= 0x7FFFFFFF;
        }
        {
            int e = g->motd_follow2;

            if (e != -1 && t >= e) {
                g->phase = ++st;
                f &= ~0x80080000;
                g->mot_kind2 &= ~0x4000;
            }
        }
        break;
    case 0:
    case 4:
        break;
    }
    g->mot_kind = f;
    run_events(t);
    h = g->mot_kind;
    m = g->motd_kind;
    if (h & 0x800) {
        h &= ~0x800;
        if ((main_mode_mask & 0xC0000) == 0 && (sub_mode_mask & 0x18000) == 0) {
            g->yang ^= 0x8000;
            g->no_revise = g->yang;
        }
    }
    if (m & 0x1000000)
        h |= 0x4000000;
    if (h & 0x1000000) {
        rotate_2d_to(g->mot_origin.x, g->mot_origin.z, g->yang, &v);
        x = g->gpos.x - v.x;
        z = g->gpos.z - v.y;
        h &= ~0x1000000;
        g->pos.x = x;
        g->pos.z = z;
    }
    if (g->flag & 0x80000) {
        h |= 0x80000000;
        g->flag &= ~0x80000;
    }
    g->mot_kind = h;
}

/* Runs the events of a move whose frame has come. */
void run_events(short k)
{
    Event *p = g->next_event;

    while (p != 0 && k >= p->at)
        event_routines[p->kind](k, p->at, &p);
    g->next_event = p;
}

/* Event 0: the end of the list. */
void event_end(int a, int b, Event **p)
{
    *p = 0;
}

/* Event 1: turns the motion over, left for right. */
void event_flip_mirror(int a, int b, Event **p)
{
    Event *v = *p;

    g->mot_kind ^= 0x400;
    *p = v + 1;
}

/* Event 2: the fighter has come to lie on the ground; action 11 (RISE) takes over. */
void event_lie_down(int a, int b, Event **p)
{
    Event *v = *p;

    g->command_first.w = 0x0B000000;
    g->down_counter = 0;
    g->down_extra = 0;
    *p = v + 1;
}

/* Event 3: sets the fighter moving, with a speed over the floor, its angle, and the number of frames
   they rise (times gravity, that is the speed upwards). */
void event_push(short a, short b, PushEvent **pp)
{
    PushEvent *p;
    short v;
    float x, y, z;

    p = *pp;
    if (a == b && !(main_mode_mask & 0xC0000) && !(sub_mode_mask & 0x18000)) {
        v = -p->angle;
        if (g->flag & 0x2000000)
            v = -v;
        v += g->yang;
        x = p->speed * sin_angle(v);
        y = p->up * stage_gravity;
        z = p->speed * cos_angle(v);
        g->spd.x = x;
        g->spd.y = y;
        g->spd.z = z;
        player_take_off(g->flag, g->mot_kind);
    }
    p++;
    *pp = p;
}

/* Event 4: plays a sound; three of them depend on the fighter or the stage. */
void event_sound(short a, short b, SoundEvent **pp)
{
    SoundEvent *p = *pp;

    if (a == b && !(main_mode_mask & 0xC0000)) {
        if (p->code == 0xA02E15)
            play_char_sound(0);
        else if (p->code == 0xA02C04)
            play_char_sound(1);
        else if (p->code == 0xA02E08)
            play_stage_hit_sound();
        else
            sound_play_game(p->code);
    }
    p++;
    *pp = p;
}

/* Event 5: sets a bit of the status. */
void event_status(int a, int b, Event **pp)
{
    Event *e = *pp;

    g->mot_kind |= 1 << (31 - e->n);
    *pp = e + 1;
}

/* Event 6: clears a bit of the status. */
void event_no_status(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->mot_kind &= ~(1 << (31 - p->n));
    *pp = p + 1;
}

/* Event 7: flips a bit of the status. */
void event_flip_status(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->mot_kind ^= 1 << (31 - p->n);
    *pp = p + 1;
}

/* Event 8: takes energy from the fighter. */
void event_hurt(int a, int b, Event **pp)
{
    Event *p = *pp;
    unsigned char c;

    g->event_hurts++;
    c = p->n;
    g->down_extra += c;
    p++;
    player_take_damage(c);
    *pp = p;
}

/* Event 9: plays a voice of the fighter. */
void event_voice(short a, short b, Event **pp)
{
    Event *p = *pp;
    int n;

    if (a == b && !(main_mode_mask & 0xC0000)) {
        if (p->n == 0x15) {
            n = 0xBD5000;
            if (g->no == 0)
                n = 0xBC5000;
            sound_play_game(n);
        } else {
            if (country == 3)
                n = cry_sounds_asia[p->n][g->chara];
            else
                n = cry_sounds[p->n][g->chara];
            if (n != 0) {
                if (g->no != 0)
                    n += voice_offset_2p[g->chara];
                sound_play_game(n);
            }
        }
    }
    p++;
    *pp = p;
}

/* Event 10: nothing. */
void event_unused_10(int a, int b, int *e)
{
    *e += 12;
}

/* Event 11: is to go on with another move if the buttons were pressed since the noted frame. The
   loop never goes back to an earlier frame: without a press in the present one it has no end. No
   move has this event. */
void event_next_on_buttons(int a, int b, ButtonsEvent **pp)
{
    Input t;
    signed char i = g->input_no;
    signed char j = g->look_buttons;
    ButtonsEvent *c = *pp;
    unsigned char v = 0;
    int hit = 0;
    unsigned short m = c->pressed;
    unsigned short n;
    unsigned char k;
    unsigned short x, y;

    while (i != j) {
        i &= 0x3F;
        t = g->inputs[i];
        n = t.pressed & 0xF;
        v = t.held;
        if ((n & m) == m) {
            hit = 1;
            break;
        }
        if (n & 4)
            break;
    }
    if (hit) {
        hit = 0;
        v &= 0xF0;
        k = c->head.n;
        n = c->held;
        if (g->flag & 0x40000000) {
            x = 0x80;
            y = 0x40;
        } else {
            x = 0x40;
            y = 0x80;
        }
        if (k != 0) {
            if (k == 0x17)
                n = x;
            else if (k == 0x16)
                n = y;
            else
                n = 1 << k;
            if (v & n)
                hit = 1;
            n = 0;
        }
        if (n != 0) {
            if (n & 0x100)
                n |= 0x100;
            if (n & 0x200)
                n |= 0x200;
            n &= 0xFF;
            if (v == n)
                hit = 1;
        }
        if (hit) {
            g->follow_kind = 0x1F;
            g->follow_move = c->move;
            g->look_guard = g->look_stick = g->input_seen = (i + 1) & 0x3F;
        }
    }
    *pp = ++c;
}

/* Event 12: nothing. */
void event_unused_12(int a, int b, int *p)
{
    *p += 8;
}

/* Event 13: clears a bit of the opponent's status. */
void event_no_status_foe(int a, int b, Event **pp)
{
    Event *p = *pp;

    g2->mot_kind &= ~(1 << (31 - p->n));
    *pp = p + 1;
}

/* Event 14: whether the fighter keeps turning towards the opponent. */
void event_turning(int a, int b, Event **pp)
{
    Event *it = *pp;

    if (it->n == 0)
        g->turn_flag |= 1;
    else
        g->turn_flag &= ~1;
    it = it + 1;
    *pp = it;
}

/* Event 15: shakes the camera up and down. */
void event_shake(short a, short b, ShakeEvent **pp)
{
    ShakeEvent *p = *pp;

    if (a == b) {
        float v = p->value;
        camera_ptr->shake_y = v;
    }
    p++;
    *pp = p;
}

/* Event 16: changes the face. */
void event_face(int a, int b, Event **p)
{
    Event *q = *p;

    g->eyes = q->n;
    if ((signed char)g->eyes > 4)
        g->eyes = 0;
    if ((signed char)g->eyes != 0) {
        g->blink_time = 0;
        g->blink_flag = 0;
    }
    q++;
    *p = q;
}

/* Event 17: a hand takes another shape. */
void event_hand(int a, int b, HandEvent **pp)
{
    HandEvent *src = *pp;
    HandPose *dst;
    int flags;
    int v;

    if (src->hand == 1)
        dst = &g->hands[0];
    else
        dst = &g->hands[1];

    flags = dst->flag;
    if (g->armor_flag & 4)
        flags &= 0xEFFFFFFF;
    else
        flags |= 0x10000000;

    if (g->chara == 0 && src->shape == 7)
        flags |= 0x08000000;
    else
        flags &= 0xF7FFFFFF;

    flags |= 0x80000000;
    dst->flag = flags;

    dst->from = src->head.at;
    dst->frames = src->frames;
    dst->shape2 = src->shape;
    v = src->shape;
    src++;
    dst->b8 = 0;
    dst->b9 = 0;
    dst->time = 0;
    dst->shape = v;
    *pp = src;
}

/* Event 18: how long the fighter has to lie on the ground when the attack has missed; after one at
   somebody who lies (attack point 4) in any case. */
void event_down_time(int a, int b, ShortEvent **c)
{
    ShortEvent *p = *c;
    unsigned short v = p->a;

    if (g->attk_point == 4 || !(g->atk_res & 2)) {
        g->down_counter = v;
        g->down_extra = 0;
    }
    p++;
    *c = p;
}

/* Event 19: nothing. */
void event_unused_19(int a, int b, int *c)
{
    *c += 8;
}

/* Event 20: nothing. */
void event_unused_20(int a, int b, int *p)
{
    *p += 4;
}

/* Event 21: from here on the motion turns the body by this angle (mov_yang). */
void event_turn(void *a, void *b, ShortEvent **c)
{
    ShortEvent *p = *c;
    short v = p->a;

    if (g->flag & 0x2000000)
        v = -v;
    g->mov_yang = -v;
    g->mot_kind |= 0x2000000;
    p++;
    *c = p;
}

/* Event 22: nothing. */
void event_unused_22(int a, int b, int *e)
{
    *e += 8;
}

/* Event 23: aims the speed so that the fighter reaches the opponent in the given time. Nothing
   happens in the scenes that show a pose. The place comes from store_three_floats, run as the
   opponent, which leaves it in scratch_vec. The two switches are stand-ins. The original tested
   the kind of the event in both places: the byte is loaded into ang's register and never read, the
   angle's sine and cosine are computed for nothing, and the first test ends its block. What the
   cases held can't be read from the code any more: the first one's results were never used, and in
   the second all cases made the same call. */
void event_run_to_foe(int a, int b, RunEvent **pp)
{
    RunEvent *p = *pp;
    Player *t;
    short ang;
    float s, c, x, z;

    if (!(main_mode_mask & 0xC0000) && !(sub_mode_mask & 0x18000)) {
        ang = g->yang;
        s = sin_angle(ang);
        c = cos_angle(ang);
        ang = p->head.kind;
        switch (ang) {
        case 0:
            x = s;
            z = c;
            break;
        case 1:
            x = c;
            z = s;
            break;
        }
        if (g->en_dist != 0.0f) {
            t = g;
            g = g2;
            g2 = t;
            switch (ang) {
            case 0:
                ang = store_three_floats();
                break;
            case 1:
                ang = store_three_floats();
                break;
            default:
                ang = store_three_floats();
                break;
            }
            g2 = g;
            g = t;
            g->yang = ang;
            x = (scratch_vec[0] - g2->old_pos.x) / p->frames;
            z = (scratch_vec[1] - g2->old_pos.z) / p->frames;
            g->spd.x = x;
            g->spd.z = z;
        }
    }
    p++;
    *pp = p;
}

/* Event 24: no speed over the floor any more. */
void event_stop(int a, int b, Event **c)
{
    Event *p = *c + 1;

    g->spd.x = 0.0f;
    g->spd.z = 0.0f;
    *c = p;
}

/* Event 25: sets a bit of the second status word. */
void event_status2(int a, int b, Event **p)
{
    Event *s = *p;

    g->mot_kind2 |= 1 << (0x1F - s->n);
    *p = s + 1;
}

/* Event 26: clears a bit of the second status word. */
void event_no_status2(int a, int b, Event **c)
{
    Event *q = *c;
    unsigned char n = q->n;

    g->mot_kind2 &= ~(1 << (31 - n));     /* rotlw of -2 */
    *c = q + 1;
}

/* Event 27: nothing. */
void event_unused_27(int a, int b, int *c)
{
    *c += 4;
}

/* Event 28: nothing. */
void event_unused_28(void *a, void *b, char **c)
{
    *c += 4;
}

/* Event 29: nothing, only goes on to the next one. The only load-add-store increment in the game
   built in r11 with addi; the 58 others (event_unused_28, event_unused_30 next door) use r0 and
   addic. A register variable on r11 reproduces it. */
void event_unused_29(void *a, void *b, char **c)
{
    register char *p asm("r11");

    p = *c;
    p += 8;
    *c = p;
}

/* Event 30: nothing. */
void event_unused_30(int a, int b, int *e)
{
    *e += 12;
}

/* Event 31: turns the fighter to the angle of a throw at the wall, the angle in the event plus that
   of the wall, and moves them round the centre of gravity with it. */
void event_turn_round_body(int a, int b, ShortEvent **pp)
{
    ShortEvent *p = *pp;
    short ang, d, old, t;
    short *tb;
    float s, c, r, cx, cz, x, z;

    if (!(main_mode_mask & 0xC0000) && !(sub_mode_mask & 0x18000)) {
        tb = (short *)&g->wall_no;
        ang = p->a;
        t = tb[g->wall_no & 3];
        ang += t;
        old = g->yang;
        d = old - ang;
        g->yang = ang;
        s = sin_angle(d);
        c = cos_angle(d);
        x = g->pos.x;
        z = g->pos.z;
        cx = g->gpos.x;
        cz = g->gpos.z;
        x = cx - x;
        z = cz - z;
        r = x * c - z * s;
        z = x * s + z * c;
        x = cx - r;
        z = cz - z;
        g->pos.x = x;
        g->pos.z = z;
    }
    p++;
    *pp = p;
}

/* Event 32: how many frames longer the fighter stays down. */
void event_down_extra(int a, int b, ShortEvent **pp)
{
    ShortEvent *r = *pp;

    g->down_extra = r->a;
    *pp = r + 1;
}

/* Event 33: nothing. */
void event_unused_33(int a, int b, int *p)
{
    *p += 12;
}

/* Event 34: nothing, not even going on to the next event. */
void event_unused_34(void)
{
}

/* Event 35: asks for effects, by bits (at_effect in move.inc), and says for how many frames feet and
   hands leave flashes behind. */
void event_effect(void *a, void *b, BitsEvent **c)
{
    BitsEvent *p = *c;

    g->effect_bits |= p->low + ((int)p->head.n << 16);
    g->effect_time = p->frames;
    *c = p + 1;
}

/* Event 36: nothing. */
void event_unused_36(int a, int b, int *c)
{
    *c += 4;
}

/* Event 37: a burst at a part of the body, for a blow inside a throw (effect 13). */
void event_part_effect(int a, int b, Event **pp)
{
    Event *p = *pp;
    unsigned char t = p->n;

    g->part_effect |= 2;
    g->effect_part = t;
    *pp = p + 1;
}

/* Event 38: nothing. */
void event_unused_38(int a, int b, int *c)
{
    *c += 4;
}

/* Event 39: the fighter takes up the weapon, or puts it back. */
void event_weapon(int a, int b, PartEvent **pp)
{
    PartEvent *p = *pp;
    unsigned char k;

    if (p->head.n == 0) {
        g->weapon_flag = 0;
        g->weapon_mtx1 = 0;
        g->weapon_mtx2 = 0;
    } else {
        k = p->part;
        if (!(g->weapon_flag & 0x20) && (g->flag & 0x2000000))
            k ^= 2;
        if (k & 2)
            g->ball_mask = -4;
        else
            g->ball_mask = -0xD;
        switch (k) {
        case 0x12:
            g->weapon_mtx1 = g->mtx[0][24];
            g->weapon_mtx2 = g->mtx[0][25];
            break;
        case 0xA:
            g->weapon_mtx1 = g->mtx[0][7];
            break;
        case 6:
            g->weapon_mtx1 = g->mtx[0][17];
            break;
        case 0x10:
            g->weapon_mtx1 = g->mtx[0][26];
            g->weapon_mtx2 = g->mtx[0][27];
            break;
        case 8:
            g->weapon_mtx1 = g->mtx[0][11];
            break;
        case 4:
            g->weapon_mtx1 = g->mtx[0][22];
            break;
        default:
            g->weapon_mtx1 = 0;
            break;
        }
        k |= 1;
        g->weapon_flag |= k;
    }
    p++;
    *pp = p;
}

/* Event 40: whether the wall stops the fighter, with the move, the damage and the sound for it. */
void event_wall_hit(int a, int b, WallEvent **pp)
{
    WallEvent *p = *pp;

    if (p->head.n == 1)
        g->mot_kind2 |= 4;
    else
        g->mot_kind2 &= ~4;
    g->wall_move = p->move;
    g->wall_damage = p->damage;
    g->wall_sound = p->sound;
    p++;
    *pp = p;
}

/* Event 41: whether the fighter can jump off the wall. */
void event_wall_jump(void *a, void *b, Event **c)
{
    Event *p = *c;

    if (p->n == 1)
        g->mot_kind2 |= 0x10;
    else
        g->mot_kind2 &= ~0x10;
    p++;                    /* not *c = p + 1: that adds into r0 */
    *c = p;
}

/* Event 42: nothing. */
void event_unused_42(int a, int b, TrailEvent **p)
{
    ++*p;
}

/* Event 43: sets a bit of the flag word. */
void event_flag(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->flag |= 1 << (31 - p->n);
    *pp = p + 1;
}

/* Event 44: clears a bit of the flag word. */
void event_no_flag(int a, int b, Event **c)
{
    Event *q = *c;
    unsigned char n = q->n;

    g->flag &= ~(1 << (31 - n));
    *c = q + 1;
}

/* Event 45: effects at a part of the body, by the bits of part_effect; all moves that have it ask for
   the glow (effect 4). */
void event_part_effects(int a, int b, PartEvent **c)
{
    PartEvent *q = *c;

    g->effect_part = q->part;
    g->part_effect |= q->head.n;
    q++;                 /* not *c = q + 1: that swaps r9 and r11 */
    *c = q;
}

/* Event 46: starts the camera of a throw. */
void event_throw_camera(short v, int unused, ShortEvent **pp)
{
    ShortEvent *r = *pp;
    int flag;

    camera_ptr->nage_no = r->head.n;
    if (r->a == 0) {
        int t = (unsigned short)g->motd_follow2 - 15;
        t -= v;
        camera_ptr->nage_last = t;
        if (t & 0x8000)
            camera_ptr->nage_last = 0;
    } else {
        camera_ptr->nage_last = r->a;
    }
    camera_ptr->nage_flag = r->b;
    flag = 0;
    if (!(main_mode_mask & 0x3000000))
        flag = 1;
    else if (!(sub_mode_mask & 0x18000))
        flag = 1;
    if ((r->b & 1) && flag == 1) {
        camera_ptr->nage_back = camera_ptr->cam_mode;
        camera_ptr->cam_mode = 0x1e;
        camera_ptr->nage_rob = g;
        camera_ptr->nage_frame = v;
    }
    r++;
    *pp = r;
}

/* Event 47: sets a bit of the flags for turning towards the opponent. */
void event_turn_flag(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->turn_flag |= 1 << (31 - p->n);
    *pp = p + 1;
}

/* Event 48: clears a bit of the flags for turning towards the opponent. */
void event_no_turn_flag(int a, int b, Event **pp)
{
    Event *e = *pp;
    unsigned int val = g->turn_flag;
    g->turn_flag = val & ~(1u << (31 - e->n));
    *pp = e + 1;
}

/* Event 49: starts the trail of a weapon or a limb. */
void event_trail(int a, int b, TrailEvent **pp)
{
    TrailEvent *r = *pp;

    trail_start(r->head.n, r->frames, r->edge1, r->edge2);
    r++;
    *pp = r;
}

/* Event 50: sets a bit for the wheels. */
void event_wheels(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->tire_flag |= 1 << (0x1F - p->n);
    *pp = p + 1;
}

/* Event 51: clears a bit for the wheels. */
void event_no_wheels(int a, int b, Event **pp)
{
    Event *p = *pp;

    g->tire_flag &= ~(1 << (31 - p->n));
    *pp = p + 1;
}

/* Event 52: gives energy back. */
void event_recover(void *a, void *b, Event **c)
{
    Event *p = *c;
    short v = g->energy;

    v += p->n;
    if (v > g->energy_max)
        v = g->energy_max;
    g->energy = v;
    p++;
    *c = p;
}

/* Event 53: plays a voice if the attack had a certain result. */
void event_voice_if(short a, short b, ResultEvent **pp)
{
    ResultEvent *p = *pp;
    int n;

    if (g->atk_res & p->result) {
        if (a == b && !(main_mode_mask & 0xC0000)) {
            if (p->head.n == 0x15) {
                n = 0xBD5000;
                if (g->no == 0)
                    n = 0xBC5000;
                sound_play_game(n);
            } else {
                if (country == 3)
                    n = cry_sounds_asia[p->head.n][g->chara];
                else
                    n = cry_sounds[p->head.n][g->chara];
                if (n != 0) {
                    if (g->no != 0)
                        n += voice_offset_2p[g->chara];
                    sound_play_game(n);
                }
            }
        }
    }
    p++;
    *pp = p;
}

/* Notes where the body faces and whether the fighter counts as crouching (a motion that goes down or
   comes up changes that half way), and ends a combo when the fighter is free again. */
void player_after_move(void)
{
    int k = g->mot_kind;
    int f = g->flag;
    int t, m, h;

    g->match_won = 0;
    g->last_guarded_no = g->guarded_no;
    if (k & 0x2000000)
        g->act_yang = g->yang + g->mov_yang;
    else
        g->act_yang = g->yang;
    if (g->mot_kind < 0) {
        if (k & 0x10000000) {
                f |= 0x800000;
            } else {
                f &= ~0x800000;
            }
    } else {
        h = g->motd_leng >> 1;
        t = g->mot_coma;
        m = (short)g->stance_from;
        if (k & 0x10000000) {
            if (g->motd_kind & 0x800000)
                f |= 0x800000;
            else if (m & 0x80)
                f |= 0x800000;
            else if (m == 4)
                f |= 0x800000;
            else if (t > h)
                f |= 0x800000;
            else
                f &= ~0x800000;
        } else {
            if (!(m & 0x80))
                f &= ~0x800000;
            else if (t > h)
                f &= ~0x800000;
            else
                f |= 0x800000;
        }
    }
    if ((k & 0x800000) || (k >= 0 && !(f & 0x8000000) && g->down_counter == 0 && g->old_down_counter == 0
            && (g->motd_kind >= 0 || g->mot_coma != g->motd_follow2))) {
        g->combo_cnt = 0;
        g->combo_damage = 0;
    }
    if (!(g->mot_kind & 0x1000))
        g->nage_combo_cnt = 0;
    g->flag = f;
}

/* After a hit with a jump attack the fighter can act again 10 frames later, if the move says so (2 in
   jump_flag). */
void player_jump_attack_hit(void)
{
    short v;

    if (g->action.b[0] != 7)
        return;
    if (!(g->atk_res & 2))
        return;
    if (!(g->jump_flag & 2))
        return;
    v = g->mot_coma;
    if (v >= g->motd_leng)
        g->free_frame = v;
    else
        g->free_frame = v + 10;
}

/* Turns the fighter towards the opponent, by the rule for what they do. */
void player_turn_to_foe(void)
{
    int a, b, c;

    g->turned = 0;
    if (g->turn_flag & 1)
        return;
    a = g->mot_kind;
    b = g->mot_kind2;
    c = g2->last_mot_kind;
    if (g->motd_kind & 0x10000) {
        player_turn_by_rule(5);
    } else if (g->turn_flag & 4) {
        player_turn_by_rule(9);
    } else if (b & 0x1000) {
        player_turn_by_rule(7);
    } else if ((a & 0x800000) && g->attk_point == 4) {
        player_turn_by_rule(6);
    } else {
        if (a & 0x8000)
            if (a & 0x10000)
                return;
        if (a & 0x23200)
            return;
        if (b & 0x40000)
            return;
        if (a & 0x4000) {
        if (!(c & 0x8080000))
            player_turn_by_rule(1);
    } else if (b & 0x20) {
        if (g->motd_kind & 0x800000) {
            if (a & 0x800000)
                player_turn_by_rule(8);
        } else
            player_turn_by_rule(0);
    } else if (a & 0x40000) {
        player_turn_by_rule(0);
    } else {
        if (g2->last_mot_kind2 & 0x20) {
            if (g->motd_kind & 0x800000) {
                if (b & 0x8000)
                    player_turn_by_rule(8);
                return;
            }
            if (c & 0x20000000) {
                player_turn_by_rule(0);
                return;
            }
        }
        if (a & 0x2000) {
            if (a & 0x40000000)
                player_turn_by_rule(3);
        } else if (a & 0x20000000) {
            if (!(g->motd_kind & 0x800000))
                player_turn_by_rule(0);
        } else if (a & 0x200008) {
            player_turn_by_rule(1);
        } else if ((a & 0x8080000) == 0x80000) {
            player_turn_by_rule(1);
        } else if ((a & 0x8020000) == 0x8020000) {
            player_turn_by_rule(0);
        } else if ((a & 0x40000000) && !(c & 0x10000) && (a & 0x800000)) {
            if (c & 0x24000)
                player_turn_by_rule(0);
            else
                player_turn_by_rule(8);
        }
        }
    }
}

/* Turns the fighter by rule n of the table turn_rules: the angle of a frame and how far it
   goes. */
void player_turn_by_rule(signed char n)
{
    const TurnRule *t;
    short d, a, lim;
    float x, z;

    if (n == 1) {
        if (g2->mot_kind & 0x10000)
            n = 1;
        else
            n = 0;
    }
    switch (n) {
    case 3:
        d = g2->last_yang - g->yang;
        break;
    case 7:
        d = g->en_dir_yang - g->gyang;
        break;
    case 9:
        d = ((const short *)&quarter_yangs)[g->wall_no] - g->act_yang;
        break;
    default:
        d = g->en_dir_yang - g->act_yang;
        break;
    }
    if (d > revise_limit || d < -revise_limit) {
        t = &turn_rules[n];
        a = t->most;
        lim = t->limit;
        if (t->beyond != 2 && (d < -lim || d >= lim)) {
            if (t->beyond == 1)
                return;
            if (t->beyond == 0)
                d -= 0x8000;
        }
        a = a * coma_step;
        if (d < -a)
            d = -a;
        else if (d > a)
            d = a;
        a >>= 2;
        if (d > -a && d < a)
            return;
        if (!(g->flag & 0x20000000) || !(g->jump_flag & 1)) {
            x = g->gpos.x;
            z = g->gpos.z;
            rotate_2d_to_scratch(d, g->pos.x - x, g->pos.z - z);
            x += scratch_vec[0];
            z += scratch_vec[1];
            g->pos.x = x;
            g->pos.z = z;
        }
        g->turned = d;
        g->yang += d;
    }
}

/* Rounds an angle up to the next sixteenth of a turn. */
static inline short next(int a)
{
    return (a & 0xFFF) ? a - (a & 0xFFF) + 0x1000 : a;
}

/* Turns a thrower in even steps to the wall or like the opponent. Nothing calls it. */
void player_turn_in_throw(void)
{
    unsigned int f = g->mot_kind;
    short a;
    int t;

    if (!(f & 0x3000))
        return;
    if (!(f & 0x40000000))
        return;
    if (f & 0x8000000)
        return;
    if (f & 0x2000) {
        g->yang = g2->last_yang;
        return;
    }
    a = g->yang;
    t = ((const short *)&quarter_yangs)[nearest_quarter[(next(a) >> 12) & 0xF]];
    a = t - a;
    a /= g->motd_main;
    g->yang += a;
}

/* Starts move x. */
int set_motion(unsigned short x)
{
    return set_motion_kind(0, x);
}

/* Starts move x for a fighter who was hit, is thrown or falls. One thing differs from set_motion:
   after a fall that turned the fighter, they face the way the body does. */
int set_motion_hurt(unsigned short x)
{
    return set_motion_kind(1, x);
}

/* Starts move no of the fighter: bits 0x8000 to 0x2000 of the number turn the sides round or keep
   the place. */
int set_motion_kind(unsigned char kind, unsigned short no)
{
    unsigned int a, b, f, w;
    short t;
    unsigned short u;
    int n;

    player_end_blink();
    g->mot_comaf = 1.0f;
    g->mot_coma = 1;
    g->acc.y = 0;
    g->follow_kind = 0;
    g->fall_from = 0;
    g->fall_least = 0;
    if (no != 0) {
        a = g->flag;
        b = g->mot_kind;
        t = g->mov_yang;
        a |= 0x100000;
        if (no & 0x4000) {
            g->b5D52 = 1;
            b &= ~0x6000400;
        }
        if (no & 0x2000) {
            g->b5D52 = 1;
            b &= ~0x4000400;
        }
        if (b & 0x2000000) {
            if ((kind == 1 && (b & 0x20000)) || (b & 0x10000))
                g->yang = g->gyang;
            else
                g->yang += t;
        }
        if (b & 0x4000000) {
            g->pos.x = g->gpos.x;
            g->pos.z = g->gpos.z;
        }
        if (b & 0x400)
            a ^= 0x2000000;
        if (no & 0x8000)
            a ^= 0x2000000;
        no &= 0x1FFF;
        g->mot_num = no;
        g->flag = a;
        start_move(no);
        player_start_motion();
        f = g->mot_kind;
        w = g->flag;
        if ((f & 0x400100) == 0x100 && (b & 0x2000100) == 0x2000100 && !(f & 0x2000000))
            g->yang += t;
        if (!(a & 0x20000000)) {
            if (g->get_on != 0)
                f &= ~0x8000000;
        }
        if (no & 0x8000)
            f ^= 0x400;
        if (b & 0x4000000)
            f |= 0x1000000;
        if (f & 0x800000) {
            g->attack_no++;
            g->atk_res = 0;
        }
        if ((w & 0x8000000) || !(f & 0x800000)) {
            g->hit_script_on = 0;
        } else {
            u = g->next_hit_script_on;
            g->next_hit_script_on = 0;
            if (u == 0) {
                g->hit_script_on = 0;
            } else {
                g->hit_script_on = u;
                g->hit_script = g->next_hit_script;
            }
        }
        if (!(w & 0x8000000) && (f & 0x800000)) {
            n = g->next_chance_on;
            g->next_chance_on = 0;
            if (n != 0)
                g->chance_on = n;
        }
        if (!(a & 0x20000000) && (b & 0x8000000) && (f & 0x20000) && g->jump_land != 0 && g->jump_off == 1)
            g->pos.y = g->gpos.y;
        if (g->mot_kind2 & 8) {
            if (w & 2)
                w &= ~0x800;
        }
        n = 0;
        if (f & 0x40000) {
            n |= 1;
            if (f & 0x10000000)
                n |= 2;
        }
        g->guarding = n;
        g->mot_kind = f;
        g->flag = w;
    } else {
        g->mot_num = 0;
        g->mot_kind &= 0x16028000;
    }
    player_set_ground();
    g->no_revise = g->yang;
}

/* The commands in the data of a move, by their first byte. Each sets something in the fighter's
   record and returns the address of the next one. */
unsigned char *(*motion_commands[])(unsigned char *) = {
    move_stop, move_next, move_frames, move_jump, move_attack, move_throw, move_lands_at, move_turned,
    move_events, move_leap,
    move_choice, move_blow_kind, move_cancel, move_reversal, move_damage_by_distance, move_unused_15,
    move_unused_16, move_unused_17, move_answer, move_throw_offset,
    move_break_fall, move_rise_cancel, move_throw_on_hit, move_unused_23, move_mash, move_unused_25,
    move_attack_size, move_damage_by_hold, move_weapon_motion,
};

/* The commands in a motion's list, such as sounds and trails, by their number. run_events carries
   out those whose frame has come. */
void (*event_routines[])(int, int, Event **) = {
    event_end, event_flip_mirror, event_lie_down, event_push, event_sound, event_status, event_no_status,
    event_flip_status, event_hurt, event_voice,
    event_unused_10, event_next_on_buttons, event_unused_12, event_no_status_foe, event_turning, event_shake,
    event_face, event_hand, event_down_time, event_unused_19,
    event_unused_20, event_turn, event_unused_22, event_run_to_foe, event_stop, event_status2,
    event_no_status2, event_unused_27, event_unused_28, event_unused_29,
    event_unused_30, event_turn_round_body, event_down_extra, event_unused_33, event_unused_34,
    event_effect, event_unused_36, event_part_effect, event_unused_38, event_weapon,
    event_wall_hit, event_wall_jump, event_unused_42, event_flag, event_no_flag, event_part_effects,
    event_throw_camera, event_turn_flag, event_no_turn_flag, event_trail,
    event_wheels, event_no_wheels, event_recover, event_voice_if,
};

short revise_limit = 364;

/* Reads the data of move n: clears what belongs to the last one and runs the commands. */
void start_move(short n)
{
    unsigned char *p;
    int f;

    g->next_move = 0;
    g->mov_yang = 0;
    g->jump_land = 0;
    g->mash_presses = 0;
    g->rise_cancel = 0;
    g->nChoices = 0;
    g->free_frame = 0;
    g->b1A7C = 0;
    g->blow_kind = 0;
    g->cancel_last = 0;
    g->weapon_flag = 0;
    g->hands[0].shape = 1;
    g->hands[1].shape = 1;
    g->event_hurts = 0;
    g->phase = 0;
    g->fall_damage = 0;
    g->turn_flag = 0;
    g->wall_no = 0;
    g->tire_flag = 0;
    g->effect_bits = 0;
    g->part_effect = 0;
    g->strength = 0;
    g->jump_off = -1;
    g->jump_weight = 1.0f;
    g->up_factor = 0;
    g->attk_scale = 0;
    if (n == 0)
        return;
    n--;
    p = (unsigned char *)moves[n];
    g->prev_mot_kind = g->mot_kind;
    g->prev_motd_kind = g->motd_kind;
    g->prev_motd_follow2 = g->motd_follow2;
    g->motd_follow2 = g->motd_follow1 = g->motd_leng = *((unsigned short **)&CROM_MOTIONS)[n * 6];
    f = ((MoveHead *)p)->status;
    g->motd_kind = f;
    f &= ~0x400;
    if (f & 0x2000000)
        g->mov_yang = -0x8000;
    if (f & 0x1000)
        f &= ~0x20000;
    g->mot_kind = f;
    g->mot_kind2 = g->motd_kind2 = ((MoveHead *)p)->more;
    g->stance_from = ((MoveHead *)p)->from;
    g->stance_to = ((MoveHead *)p)->to;
    p += sizeof(MoveHead);
    do
        p = motion_commands[*p](p);
    while (p != 0);
    if (!(g->mot_kind2 & 0x800))
        player_clear_trails();
    if (g->flag & 0x2000000) {
        g->mov_yang = -g->mov_yang;
        g->attk_angle = -g->attk_angle;
        g->b1A78 = D_7AC38[g->b1A78];
    }
    if (g->motd_kind & 0x800000) {
        short a = g->motd_main;
        short b = g->motd_follow2;

        if (!(g2->old_flag & 0x24000000)) {
            g->prev_attk_limbs = g->attk_limbs;
            g->prev_frames_left = g->prev_motd_follow2 - g->old_mot_coma;
            g->f1A14 = g->f1A10;
            if ((g->attk_limbs = attk_unit_limbs[g->attk_unit]) != 0) {
                float len = 0;
                float fa, fb, x;
                short sa, sb;
                int k;
                float lo, hi;

                len *= 0.9;
                x = len / g->en_dist;
                sa = a << 8;
                sb = b << 8;
                fa = sa;
                fb = sb - sa;
                k = g->attk_point;
                lo = attk_factor_limits[k].lo;
                hi = attk_factor_limits[k].hi;
                x = x > hi ? hi : x < lo ? lo : x;
                g->f1A0C = x / fa;
                g->f1A10 = x / fb;
                return;
            }
        }
    }
    g->attk_limbs = 0;
}

/* Command 0: the end, without events. */
int move_stop(void)
{
    g->next_event = 0;
    g->events = 0;
    return 0;
}

/* Command 1: the move that follows by itself: a number, one of four of the fighter's own moves, or the
   same again (0x7FFF). */
MoveCmd *move_next(MoveCmd *c)
{
    MoveList *p = g->moves;
    unsigned short v = c->n;

    switch (v) {
    case 0x7ffe: v = p->stand; break;
    case 0x7ffd: v = p->crouch; break;
    case 0x7ffc: v = p->guard; break;
    case 0x7ffb: v = p->guard_crouch; break;
    }

    g->next_move = v;
    return c + 1;
}

/* Command 2: the frames of the attack and the one from which the next move can start. */
FramesCmd *move_frames(FramesCmd *p)
{
    g->motd_main = p->first;
    g->motd_follow1 = p->last;
    g->motd_follow2 = p->total;
    g->phase = 1;
    g->mot_kind |= 0x40000000;
    if (g->motd_leng < g->motd_main) {
        if (board_switches & 0x20)
            for (;;) ;
        g->motd_main = g->motd_leng;
    }
    if (g->motd_leng < g->motd_follow1) {
        if (board_switches & 0x20)
            for (;;) ;
        g->motd_follow1 = g->motd_leng;
    }
    if (g->motd_leng < g->motd_follow2) {
        if (board_switches & 0x20)
            for (;;) ;
        g->motd_follow2 = g->motd_leng;
    }
    return p + 1;
}

/* Command 3: a jump: its frames, the height on landing and the weight. */
JumpCmd *move_jump(JumpCmd *s)
{
    float t;

    g->jump_off = s->off;
    g->jump_hold = s->hold;
    g->jump_land = s->land;
    g->land_height = s->height;
    g->jump_flag = s->flag;
    g->free_frame = s->free;
    g->up_factor = s->factor;
    t = s->weight;
    g->jump_weight = t + 1.0f;
    g->acc.y = -(t * stage_gravity);
    return s + 1;
}

/* Command 4: an attack. */
AttackCmd *move_attack(AttackCmd *p)
{
    g->attk_unit = p->unit;
    g->attk_point = p->point;
    g->base_damage = p->damage;
    g->motd_damage = p->damage;
    g->stun = p->how;
    g->attk_angle = -p->angle;
    g->attk_bits = p->mask;
    g->hit_sounds = p->sound;
    g->strength = p->strength;
    g->stun_guarded = p->guarded;
    g->stun_hit = p->hit;
    g->stun_counter = p->counter;
    g->attacks++;
    if (g->flag & 0x2000000) {
        if (g->weapon_flag & 0x20) {
            if ((unsigned int)(g->attk_unit - 0x2b) > 1)
                g->attk_unit = attk_unit_mirrored[g->attk_unit];
        } else {
            g->attk_unit = attk_unit_mirrored[g->attk_unit];
        }
    }
    return p + 1;
}

/* Command 5: a throw and its damage. The order of the statements was found by search: the scheduler
   puts the store to throws before the one to to_wall_first, though the source has them the other
   way round. */
ThrowCmd *move_throw(ThrowCmd *c)
{
    g->attk_bits = c->foe_move;
    g->mov_yang = -c->angle;
    g->motd_damage = c->damage;
    g->to_wall_last = c->high;
    g->to_wall_first = c->low;
    g->throws++;
    return c + 1;
}

/* Command 6: the frame in which the fighter hits the ground, and how far the motion turns the body. */
LandCmd *move_lands_at(LandCmd *p)
{
    g->jump_land = p->frame;
    g->mov_yang = -p->angle;
    return p + 1;
}

/* Command 7: how far the motion turns the body. */
MoveCmd *move_turned(MoveCmd *r)
{
    g->mov_yang = -r->n;
    return r + 1;
}

/* Command 8: the end; the events follow. */
int move_events(MoveCmd *c)
{
    Event *p = (Event *)(c + 1);

    g->next_event = p;
    g->events = p;
    return 0;
}

/* Command 9: a leap at the opponent. */
LeapCmd *move_leap(LeapCmd *s)
{
    float z, t;

    g->air_time = s->frames;
    z = s->weight;
    t = z * stage_gravity;
    g->jump_weight = z + 1.0f;
    g->acc.y = -t;
    g->leap_x = s->x;
    g->leap_y = s->y;
    return s + 1;
}

/* Command 10: one of several moves that can follow. */
Choice *move_choice(Choice *c)
{
    if (g->nChoices == 0)
        g->choices = c;
    g->nChoices++;
    return c + 1;
}

/* Command 11: what kind of blow the attack is. A mirrored fighter strikes with the other side. */
BlowCmd *move_blow_kind(BlowCmd *r)
{
    unsigned int v = r->bits;

    if (g->flag & 0x02000000)
        v ^= 0x80000000;
    g->blow_kind |= v;
    g->grab_move = r->more;
    g->h1A40 = r->n;
    return r + 1;
}

/* Command 12: the frames in which the move can be broken off with another. */
CancelCmd *move_cancel(CancelCmd *p)
{
    g->cancel_last = p->last;
    g->cancel_back = p->back;
    g->cancel_first = p->first;
    return p + 1;
}

/* Command 13: the frame in which a move that turns the opponent's throw into an own one joins in
   (act_throw_reversal), and how long before the throw. No move uses it. */
ReversalCmd *move_reversal(ReversalCmd *p)
{
    g->reversal_frame = p->frame;
    g->reversal_rest = p->foe_rest;
    return p + 1;
}

/* Command 14: damage that depends on the distance: the attack's own at one, another at a second,
   and a straight line between the two, over a third in the middle if there is one. */
DistanceCmd *move_damage_by_distance(DistanceCmd *p)
{
    float hi = p->from, lo = p->to, mid, x, t;
    unsigned char a = p->damage;
    unsigned char m = p->middle_damage;
    unsigned char b = g->motd_damage;
    unsigned char n = b;

    mid = p->middle;
    x = g->en_dist;
    if (hi < lo) {
        b = a;
        a = n;
        t = hi;
        hi = lo;
        lo = t;
    }
    if (x < lo) {
        g->motd_damage = a;
    } else if (x > hi) {
        g->motd_damage = b;
    } else {
        if (m != 0) {
            if (mid > x) {
                b = m;
                hi = mid;
            } else {
                a = m;
                lo = mid;
            }
        }
        g->motd_damage = a + (b - a) * (x - lo) / (hi - lo);
    }
    return p + 1;
}

/* Command 15: nothing. */
char *move_unused_15(char *p)
{
    return p + 4;
}

/* Command 16: nothing. */
char *move_unused_16(char *p)
{
    return p + 4;
}

/* Command 17: nothing. */
char *move_unused_17(char *p)
{
    return p + 8;
}

/* Command 18: the move the opponent can answer a throw with, the frame in which that begins, and the
   last one to ask for it. */
AnswerCmd *move_answer(AnswerCmd *p)
{
    int f;
    short x, y, m;

    f = p->flags;
    if (g2->last_mot_kind2 & 0x200)
        f = 0x68000002;
    g->answer_flags = f;
    g->answer_move = p->n;
    x = p->frame;
    y = p->until;
    g->answer_frame = x;
    if (x < y)
        m = x;
    else
        m = y;
    g->answer_until = *(signed char *)&g->answer_wait = m;
    g->answer_until2 = *(signed char *)&g->answer_wait2 = m - 5;
    return p + 1;
}

/* Command 19: where the thrown one stands, seen from the thrower. Passed over here: act_thrown_kind
   looks for it. */
char *move_throw_offset(char *p)
{
    return p + 0x10;
}

/* Command 20: when and how the fighter can break the fall. */
FallCmd *move_break_fall(FallCmd *c)
{
    g->fall_from = c->from;
    g->fall_least = c->least;
    g->fall_in_air = c->in_air;
    g->fall_damage = c->damage;
    return c + 1;
}

/* Command 21: from when on getting up can be broken off with a punch or a kick. */
MoveCmd *move_rise_cancel(MoveCmd *p)
{
    g->rise_cancel = p->n;
    return p + 1;
}

/* Command 22: the throw that follows if the attack hits. Passed over here: try_touch_throw looks
   for it. */
char *move_throw_on_hit(char *p)
{
    return p + 4;
}

/* Command 23: nothing. */
char *move_unused_23(char *p)
{
    return p + 8;
}

/* Command 24: the move that follows if the buttons are pressed often enough. */
MashCmd *move_mash(MashCmd *c)
{
    g->mash_first = c->first;
    g->mash_last = c->last;
    g->mash_move = c->move;
    g->mash_presses = c->presses;
    return c + 1;
}

/* Command 25: nothing. */
char *move_unused_25(char *p)
{
    return p + 8;
}

/* Command 26: how much larger the balls of the part that strikes are. */
MoveCmd *move_attack_size(MoveCmd *p)
{
    g->attk_scale = attk_scales[p->b];
    return p + 1;
}

/* Command 27: damage by how long buttons were held. */
HoldCmd *move_damage_by_hold(HoldCmd *p)
{
    Input *e;
    unsigned int mask, m;
    short *q;
    short v;
    short r;
    short a, b, c, d;
    unsigned char i;

    e = &g->inputs[(g->input_seen - 1) & 0x3F];
    m = e->let_go;
    mask = p->mask & m;
    q = e->time;
    v = (mask & 1) ? *q : 0;
    q++;
    for (i = 1; i <= 6; i++) {
        mask >>= 1;
        if (mask & 1) {
            if (*q > v)
                v = *q;
        }
        q++;
    }

    a = p->from;
    c = p->to;
    b = p->least;
    d = p->most;
    if (v <= a)
        r = b;
    else if (v >= c)
        r = d;
    else
        r = b + (d - b) * (v - a) / (c - a);

    g->motd_damage = r;
    return p + 1;
}

/* Command 28: the motion that moves the weapon. */
MoveCmd *move_weapon_motion(MoveCmd *s)
{
    g->weapon_motion = s->n;
    g->weapon_flag |= 0x20;
    return s + 1;
}

/* Puts the fighter into the air: the body's place becomes the fighter's, with the status bits for
   it. */
void player_take_off(int a, int b)
{
    if (!(a & 0x20000000)) {
        g->pos.y = g->gpos.y;
        if (!(g->jump_flag & 1)) {
            g->pos.x = g->gpos.x;
            g->pos.z = g->gpos.z;
        }
        a |= 0x20000000;
    }
    a |= 0x10000000;
    g->flag = a;
    b |= 0x8000000;
    g->mot_kind = b;
}

/* Ends the time in the air: the fighter's place is taken back from where the body is. */
void player_touch_down(int a, int b)
{
    if (a & 0x20000000) {
        if (!(g->jump_flag & 1)) {
            ((void (*)(float, float, int))rotate_2d_to_scratch)(g->mot_origin.x, g->mot_origin.z,
                (unsigned short)g->yang);
            g->pos.x -= scratch_vec[0];
            g->pos.z -= scratch_vec[1];
        }
        a &= 0xDFFFFFFF;
        b &= 0xF7FFFFFF;
        g->flag = a;
        g->mot_kind = b;
        g->mot_origin.y = g->gpos.y - g->pos.y;
    }
}

/* The line for what the blow has led to among the moves that can follow, or 0: 1 it has hit, 2 it was
   guarded, 4 it has hit as a counter (a line for 1 will do), 3 the one thrown has no energy left. */
Choice *find_follow_up(unsigned char type)
{
    Choice *p = g->choices;
    unsigned char n = g->nChoices;

    for (; n; n--) {
        if (type == p->kind)
            return p;
        if ((type == 4) & (p->kind == 1))
            return p;
        p++;
    }
    return 0;
}

/* Whether the fighter goes on guarding: holds the motion at its frame, or takes the guard that fits
   the attack coming. */
int player_hold_guard(void)
{
    unsigned short id;
    short m, n;
    Player *t;
    FramesCmd *e;

    if ((g->mot_kind & 0x40000) && g->last_guarded_no == g->guarded_no) {
        m = g->motd_main;
        m--;
        if (m <= 0)
            m = 1;
        n = g->mot_coma;
        do {
            if (n > m)
                n = m;
            g->mot_coma = n;
            g->mot_comaf = n;
            return 1;
        } while (0);
    }
    if (g->en_flag >= 0) {
        t = g;
        g = g2;
        g2 = t;
        id = attack_hit_table_lookup(0);
        g2 = g;
        g = t;
        if (id != 0 && (moves[id - 1]->status & 0x40000)) {
            e = find_move_command(id, 2);
            if (e != 0) {
                short k = g2->last_motd_main - g2->last_mot_coma;
                short l = e->first - 1;

                if (l >= k) {
                    set_motion(id);
                    return 1;
                }
            }
        }
    }
    return 0;
}

/* Takes d from the energy, and with it what the opponent has saved up in guard attacks (ga_damage);
   counts it for the combo and gives the opponent points for it. */
void player_take_damage(short d)
{
    short n, old;

    g->taken_strength = g2->strength;
    if (g->flag & 0x4000000)
        return;
    if (config_flags & 2)
        return;
    n = g->energy;
    g->taken_damage = d;
    old = g->energy;
    if (main_mode_mask & 0x30030C00)
        return;
    if (game_timer == 0)
        return;
    g->combo_damage += d;
    n -= d;
    if (g2->ga_damage != 0) {
        n -= g2->ga_damage;
        g->combo_damage += g2->ga_damage;
        g2->ga_cnt = 0;
        g->ga_cnt = 0;
        g2->ga_damage = 0;
        g->ga_damage = 0;
    }
    if (n <= 0) {
        n = 0;
        g->flag |= 0x4000000;
        if ((g2->mot_kind2 & 8) && (g2->atk_res & 2))
            g2->super_ko |= 1;
        else
            g2->super_ko &= ~1;
    }
    g->energy = n;
    n = old - n;
    if (g2->atk_res & 0xE) {
        if (g->combo_cnt > g->down_combo_cnt)
            g2->vipers += n * (g->combo_cnt + 1);
        else
            g2->vipers += n * (g->down_combo_cnt + 1);
    } else if (g->mot_kind & 0x1000)
        g2->vipers += n * (g->nage_combo_cnt + 1);
}

/* Copies the list of the character's models, which depends on the armour that is left, and puts
   head and hands in. */
void player_set_models(Chara *p)
{
    int idx = g->armor_flag;
    int i;
    int *s, *d;

    idx = (idx >> 2) & 3;
    s = p->models[idx];
    d = g->models;
    for (i = 0; i < 24; i++)
        *d++ = *s++;

    s = p->shadows[idx];
    d = g->shadow_models;
    for (i = 0; i < 24; i++)
        *d++ = *s++;

    if ((*(int *)&g->chara & 0xFFFF0000) == 0x0E010000 && (g->armor_flag & 4) == 0)
        g->shadow_models[3] = 0x14AA;

    player_set_head(p);
    ((void (*)(int *))player_set_hands)(p);
}

/* Puts fighter "type" at a place, so that the task begins anew there. */
void player_place(signed char type, float x, float y, float z, short f_c)
{
    Player *obj;
    unsigned char *p;

    obj = *player_place_objects[type];
    obj->routine = player;
    obj->parts_on_ground = 0;
    obj->on_ground = 0;
    obj->parts_below = 0;
    obj->below_floor = 0;
    obj->no = type;
    obj->pos.x = x;
    obj->pos.y = y;
    obj->pos.z = z;
    obj->yang = f_c;
    obj->flag |= 1;
    p = chara_records[obj->chara];
    obj->texture_no = p[obj->color * 2 + 0x67];
    obj->more_texture_no = p[obj->color * 2 + 0x6b];
}

/* Loads the costume's textures if the fighter or the costume has changed. */
void player_load_textures(unsigned char no)
{
    Player *p = *player_load_objects[no];
    Chara *c;

    if (p->chara != loaded_charas[no] || p->color != loaded_colors[no]) {
        loaded_charas[no] = p->chara;
        loaded_colors[no] = p->color;
        c = chara_records[p->chara];
        texture_load(c->textures[p->color], 0, 0, no);
        if (c->more_textures[p->color] != 0xFF)
            texture_load(c->more_textures[p->color], 0, 0, no + 3);
        else
            texture_queue_clear(no + 3);
        dma_time = 0;
        tex_exec_count = 0;
        lzss_max_comp = 0;
        dma_vwait = 0;
        dma_miss = 0;
        lzss_miss = 0;
    }
}

/* Puts in the model of the head with the face shown now. */
void player_set_head(Chara *p)
{
    short **b;
    short *s;

    if ((*(int *)&g->chara & ~0xFFFF) == 0x0E010000)
        p = chara_records[15];
    b = *p->heads;
    if (g->armor_flag & 4)
        s = b[1];
    else
        s = b[0];
    ((void (*)(void *))player_blink)(p);
    g->models[3] = s[(signed char)g->eyes];
    if (!(g->kao_model & 0x80) && (board_switches & 0x80))
        g->models[3] = s[g->kao_model];
}

/* Opens the eyes again. */
void player_end_blink(void)
{
    if (g->blink_flag & 1) {
        if (g->blink_flag & 2)
            g->eyes = 3;
        else
            g->eyes = 0;
    }
    g->blink_flag = 0;
    g->blink_time = 0;
}

/* Blinks now and then. */
void player_blink(void)
{
    int n = g->blink_time;

    if (n != 0) {
        if ((g->blink_time = n - 1) == 0) {
            if (g->blink_flag & 1) {
                if (g->blink_flag & 2)
                    g->eyes = 3;
                else
                    g->eyes = 0;
                g->blink_flag = 0;
                g->blink_time = 0x40;
            }
        }
        return;
    }
    switch (g->chara) {
    case 0:
    case 2:
    case 3:
    case 7:
    case 10:
    case 11:
        g->blink_flag = 0;
        if (g->eyes != 0 && g->eyes != 3)
            return;
        if (g->eyes == 3)
            g->blink_flag |= 2;
        break;
    default:
        if (g->eyes != 0)
            return;
        break;
    }
    if (!(random_hash() & 0x7F)) {
        g->blink_flag |= 1;
        g->blink_time = 4;
        if (g->blink_flag & 2)
            g->eyes = 4;
        else
            g->eyes = 2;
    }
}

/* Puts in the models of both hands. */
void player_set_hands(void)
{
    Chara *e = chara_records[g->chara];
    unsigned int k = (g->armor_flag >> 2) & 1;
    HandPose *a = &g->hands[0];
    HandPose *b = &g->hands[1];
    short **t;

    ((Cfg *)a)->mirror = k;
    ((Cfg *)b)->mirror = k;
    t = e->hands[k];
    if (g->flag & 0x2000000) {
        player_set_hand(e, a, t[1], &g->models[11]);
        player_set_hand(e, b, t[0], &g->models[7]);
        if (board_switches & 0x80) {
            if (g->left_hand >= 0)
                g->models[7] = t[0][g->left_hand];
            if (g->right_hand >= 0)
                g->models[11] = t[1][g->right_hand];
        }
    } else {
        player_set_hand(e, a, t[0], &g->models[7]);
        player_set_hand(e, b, t[1], &g->models[11]);
        if (board_switches & 0x80) {
            if (g->left_hand >= 0)
                g->models[11] = t[1][g->left_hand];
            if (g->right_hand >= 0)
                g->models[7] = t[0][g->right_hand];
        }
    }
}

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

/* How high the body stands, and how high the ground below it is: 0 in the ring, lower around it. */
void player_set_ground(void)
{
    int f = g->mot_kind;

    if (f & 0x20000) {
        if (f & 0x2000) {
            if (f & 0x8000)
                g->ypos_adjust = 0;
        } else
            g->ypos_adjust = 0;
    } else if ((f & 0x1000) && (short)g->stance_from == 4)
        g->ypos_adjust = 0;
    else if (f & 4)
        g->ypos_adjust = 0;
    else
        g->ypos_adjust = g->chara_data->ypos_adjust;
    if ((g->older_mot_kind ^ f) & 4) {
        g->pos.y = g->ypos_adjust;
        if (g->beside_ring != 0)
            g->pos.y -= stage_h;
    }
    if (g->gpos.x < -stage_x || stage_x < g->gpos.x || g->gpos.z < -stage_x || stage_x < g->gpos.z) {
        if (stage_no == 4 && (g->flag & 8)) {
            g->ypos_adjust -= 1.0f;
            g->ground_y = -1.0f;
        } else {
            g->ypos_adjust -= stage_h;
            g->ground_y = -stage_h;
        }
        g->flag |= 0x8000;
    } else {
        g->ground_y = 0;
        g->flag &= ~0x8000;
    }
}

/* The height of the ground at (x, y): 0, or lower outside the ring. */
float ground_height(float x, float y)
{
    float v = stage_x + 0.05;

    if (x < -v || v < x || y < -v || v < y)
        return -stage_h;
    return 0;
}

/* How high the ground is below the fighter, or 0 as long as no wall is broken. Nothing calls it. */
float broken_wall_height(void)
{
    float v = 0;

    if (coli_ptr->wall_break != 0)
        v = g->ground_y;
    return v;
}

int zanzou_root_x[] = {0};

/* Afterimages of a blow, and what is loaded

   The two ends of the trail behind an arm or leg ("zanzou", afterimage), as the debug window
   sets them. loaded_charas and loaded_colors: fighter and costume of both players whose
   textures are loaded, 255 for none. */

int zanzou_root_y = 0;

int zanzou_root_z = 0;

int zanzou_leaf_x[] = {0};

int zanzou_leaf_y = 0;

int zanzou_leaf_z = 0;

unsigned char loaded_charas[] = {255, 255, 0, 0};

unsigned char loaded_colors[] = {255, 255, 0, 0};

unsigned short *config_energies[] = {energy1, energy2};

Player **player_place_objects[] = {player0_ptr, player1_ptr};

/* Where the addresses of the two fighters' records are kept. The last two words aren't used here. */
Player **player_load_objects[] = {player0_ptr, player1_ptr, (Player **)0x3B23D70A, (Player **)0x3D000000};

/* The entry zanzou_debug of the debug windows: starts a trail. */
void zanzou_debug(void)
{
    Player *save_g;
    Player *save_g2;

    save_g = g;
    g = (Player *)(*(int *)&player0_ptr);
    save_g2 = g2;
    g2 = (Player *)(*(int *)&player1_ptr);

    trail_start(zanzou_unit, zanzou_end, zanzou_root_x, zanzou_leaf_x);

    g = save_g;
    g2 = save_g2;
}

/* Nothing, and nothing calls it or points to it. */
void F_4497C(void)
{
}

/* Test of the data: lists the moves whose last frame lies behind the end of the motion, and
   stops. */
void check_move_frames(void)
{
    short no[0x200];
    short want[0x200];
    short len[0x200];
    char buf[16];
    short i, n, cnt;
    FramesCmd *f;

    if (!(board_switches & 0x80))
        return;
    cnt = CROM_MOTION_COUNT;
    n = 0;
    f = 0;
    for (i = 1; i <= cnt; i++) {
        MotionData *m = &CROM_MOTIONS[i];
        MoveHead *p = moves[i - 1];
        short l;

        p++;
        f = (FramesCmd *)p;
        l = *m[-1].length;
        if (f->kind == 2) {
            short w = f->total;

            if (w > l) {
                no[n] = i;
                want[n] = w;
                len[n] = l;
                n++;
            }
        }
    }
    if (n != 0) {
        draw_text("wrong data for mothead. follow2_coma > length", text_layer, 0xA, 2, 0, 0);
        for (i = 0; i < n; i++) {
            *(char **)buf = motion_names->name[no[i]];
            draw_text(*(char **)buf, text_layer, 0xA, i + 5, 0, 0);
            sprintf(buf, "%d", want[i]);
            draw_text(buf, text_layer, 0x26, i + 5, 0, 0);
            sprintf(buf, "%d", len[i]);
            draw_text(buf, text_layer, 0x32, i + 5, 0, 0);
        }
        while (1)
            ;
    }
}

/* Lets the fighter slide on for wgu_timer frames, slower and slower. */
void player_slide(void)
{
    if (g->wgu_timer == 0)
        return;
    g->pos.x += g->wgu_spdx;
    g->pos.z += g->wgu_spdz;
    g->wgu_timer--;
    g->wgu_spdx *= wal_gu_gen;
    g->wgu_spdz *= wal_gu_gen;
}
