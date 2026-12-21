/* FUNC 0x62144 0x265C */
/* RODATA 0xB1890 */
/* DATA 0x279724 */

/* The computer's fighter */

#include "cpu.h"
#include "player.h"
#include "task.h"

#define min(a, b) (short)((a) < (b) ? (a) : (b))

register Cpu *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef struct {
    void (*choose)(int);
    void (*run)(int);
} Mode;

typedef struct Item Item;

extern int main_mode_mask, sub_mode_mask, cpu_difficulty, frame_count;
extern unsigned int match_time, debug_switches;
extern unsigned char who_plays, match_no, survival_mode, board_switches, *sequence_buttons[];
extern unsigned char *sequence_frames[];
extern CpuLevel cpu_levels[];
extern Player *player0_ptr, *player1_ptr;
extern Entry *entry1_ptr, *entry2_ptr;
extern CpuList cpu_attacks[], cpu_attacks_foe_behind[], cpu_attacks_foe_attacks[], cpu_attacks_crouching[];
extern CpuList cpu_attacks_air[], cpu_attacks_foe_down[], cpu_attacks_stance[], cpu_stance_foe_behind[];
extern CpuList cpu_throws[], cpu_throws_foe_crouches[], cpu_back_throws[], cpu_back_throws_crouches[];
extern unsigned short cpu_rise_sequences[], cpu_low_guard_attacks[], cpu_guard_attacks[][4];

extern unsigned char random_hash(void);

void cpu_init(void);
void cpu0_step(void);
void cpu1_step(void);
void cpu_stop_sequence(void);
void cpu_step(void);
void cpu_set_level(void);
void cpu_look(void);
void cpu_count_down(void);
void cpu_set_rates(void);
void cpu_run_mode(void);
void cpu_run_sequence(void);
unsigned char cpu_mirror_buttons(unsigned char);
void cpu_choose_mode();
void cpu_mode_none();
void cpu_mode_turn();
void cpu_mode_forward();
void cpu_mode_backward();
void cpu_mode_rise();
void cpu_mode_attack();
void cpu_mode_throw();
void cpu_mode_close_in();
void cpu_mode_cancel();
void cpu_mode_guard();
void cpu_mode_dodge();
void cpu_mode_recover();
void cpu_mode_answer_throw();
void cpu_mode_shake();
void cpu_mode_face();
void cpu_mode_guard_attack();
int cpu_try_guard_attack(int);
int cpu_try_recover(int);
int cpu_try_cancel(int);
int cpu_try_answer_throw(int);
int cpu_try_guard(int);
int cpu_try_dodge(int);
int cpu_try_attack(int);
void cpu_press(unsigned char, signed char);
void cpu_end_mode(void);
int cpu_pick_sequence(unsigned short **table, short n);
unsigned char cpu_random(void);
void cpu_read_step(signed char i, unsigned char *out);
void *cpu_start_sequence(short a, int b);
int cpu_try_face(unsigned int x);
int cpu_try_forward(int flags);
int cpu_try_rise(unsigned int x);
int cpu_try_shake(int x);
unsigned int cpu_try_throw(unsigned int a);
int cpu_try_turn(int x);

/* Strength of the computer player

   The level by difficulty (VERY EASY to VERY HARD) and by the number of the match. What a level
   means is in cpu_levels (cpu.s). */

/* By difficulty and by the number of the match. */
const signed char cpu_levels_by_match[][10] = {
    {0, 1, 3, 4, 6, 7, 9, 27, 25, 30},
    {1, 3, 5, 7, 9, 11, 13, 28, 27, 30},
    {2, 6, 8, 10, 13, 15, 18, 30, 28, 30},
    {3, 10, 13, 16, 19, 21, 24, 30, 29, 30},
    {6, 15, 18, 22, 24, 26, 28, 30, 30, 30},
};

const unsigned char cpu_levels_by_match_2[][32] = {
    {0, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 6, 7, 8, 9, 10, 12, 14, 15, 16, 17, 19, 21, 23, 24, 25, 26, 27, 28, 29, 30, 30},
    {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 27, 29, 30, 30, 30, 30, 30, 30},
    {2, 3, 5, 6, 8, 9, 11, 12, 14, 15, 17, 18, 20, 21, 23, 24, 26, 27, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30},
    {3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 28, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30},
    {4, 6, 9, 11, 14, 16, 19, 21, 23, 26, 29, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30, 30},
};

/* Button sequences for the computer player

   cpu_mode_recover takes one of the eight, by the number of the frame. The sequences
   themselves are in cpu_lists.s. */

/* The sequence by the lowest three bits of the frame's number. */
const short cpu_recover_sequences[] = {624, 632, 637, 641, 642, 644, 646, 645};

/* Eight numbers for cpu_start_sequence; the frame counter picks one. */
const unsigned short cpu_answer_sequences[] = {624, 641, 646, 632, 642, 643, 645, 637};

/* Button sequences for the computer player

   cpu_mode_attack takes one of the first eight, by the number of the frame, while the computer's
   fighter runs. The sequences themselves are in cpu_lists.s. */

/* The sequence by the lowest three bits of the frame's number; the last three are never taken. */
const short cpu_run_sequences[] = {1, 246, 371, 441, 521, 624, 281, 281, 0, 0, 0};

/* The task "cpu0", first call: the computer plays the first fighter. */
void cpu0(void)
{
    register Player *s14 asm("r28") = g;
    register Player *s15 asm("r29") = g2;

    g = player0_ptr;
    g2 = player1_ptr;
    cpu_init();
    cur->routine = cpu0_step;
    g = s14;
    g2 = s15;
}

/* The task "cpu1", first call: the computer plays the second fighter. */
void cpu1(void)
{
    Player *og, *oh;

    og = g;
    g = player1_ptr;
    oh = g2;
    g2 = player0_ptr;
    cpu_init();
    g = og;
    g2 = oh;
    cur->routine = cpu1_step;
}

/* Clears the computer player and takes its values for the level, by difficulty and match. */
void cpu_init(void)
{
    int n;

    n = cpu_levels_by_match[cpu_difficulty][match_no - 1];
    if (main_mode_mask & 0x30000000)
        n = 0x1F;
    cur->cpu_flag = 0;
    cur->old_cpu_flag = 0;
    cur->cpu_mode = 0;
    cur->dont_act = 0;
    cur->land = 0;
    cur->wait = 0;
    cur->backdash = 0;
    cur->waza_no = 0;
    cur->step = 0;
    cur->csw_level = 0;
    cur->csw_point = 0;
    cur->csw_timer = 0;
    cur->guard_no = 0;
    cur->attack_wait = 0;
    cur->nage_wait = 0;
    cur->guard_wait = 0;
    cur->down_wait = 0;
    cur->waza_chk_flag = 0;
    cur->waza_chk_no = 0;
    cur->debug_rank = 0;
    cur->cpu_rank = n;
    cur->level_wait.attack = cpu_levels[n].wait.attack;
    cur->level_wait.nage = cpu_levels[n].wait.nage;
    cur->level_wait.guard = cpu_levels[n].wait.guard;
    cur->level_rate.attack = cpu_levels[n].rate.attack;
    cur->level_rate.nage = cpu_levels[n].rate.nage;
    cur->level_rate.guard = cpu_levels[n].rate.guard;
    cur->level_rate.yoke = cpu_levels[n].rate.yoke;
    cur->level_rate.kaeshi = cpu_levels[n].rate.kaeshi;
    cur->level_rate.cancel = cpu_levels[n].rate.cancel;
    cur->level_rate.gacha = cpu_levels[n].rate.gacha;
    cur->level_rate.ukemi = cpu_levels[n].rate.ukemi;
    cur->Drate.attack = 0;
    cur->Drate.nage = 0;
    cur->Drate.guard = 0;
    cur->Drate.yoke = 0;
    cur->Drate.kaeshi = 0;
    cur->Drate.cancel = 0;
    cur->Drate.gacha = 0;
    cur->Drate.ukemi = 0;
    cur->Dwait.attack = 0;
    cur->Dwait.nage = 0;
    cur->Dwait.guard = 0;
    cur->attack_wait = 8;
    cur->nage_wait = 8;
    cpu_end_mode();
    cpu_stop_sequence();
}

/* One frame of the task "cpu0". */
void cpu0_step(void)
{
    Player *save14, *save15;

    if ((entry1_ptr->flag & 2) == 0) {
        save14 = g;
        save15 = g2;
        g = player0_ptr;
        g2 = player1_ptr;
        cpu_step();
        g = save14;
        g2 = save15;
    }
}

/* One frame of the task "cpu1". */
void cpu1_step(void)
{
    Player *a, *b;

    if ((entry2_ptr->flag & 2) == 0) {
        a = g;
        b = g2;
        g = player1_ptr;
        g2 = player0_ptr;
        cpu_step();
        g = a;
        g2 = b;
    }
}

/* One frame of a computer player: look, choose, press buttons; or the sequence under test. */
void cpu_step(void)
{
    unsigned short *e;

    if (debug_switches & 0x4000000)
        return;
    if (cur->waza_chk_flag != 0) {
        cpu_look();
        if ((cur->csw_flag & 1) && cur->waza_chk_no && !(cur->cpu_flag & 1)) {
            unsigned short **t = cpu_attacks[g->chara].list;
            e = t[cur->waza_chk_no];
            cpu_start_sequence(*e, e);
        }
        cpu_run_sequence();
        g->buttons = cpu_mirror_buttons(cur->csw_level);
    } else {
        cpu_set_level();
        cpu_look();
        cpu_count_down();
        cpu_set_rates();
        cpu_run_mode();
    }
}

/* The level during a fight: from the third match on one more every 15 seconds, at most 30. */
void cpu_set_level(void)
{
    unsigned char n;
    unsigned int k;

    if (!(main_mode_mask & 0x1000000))
        return;
    if (!(sub_mode_mask & 0x180000))
        return;
    if (!(who_plays == 1 || who_plays == 2))
        return;
    if (survival_mode == 0 && match_no > 2) {
        n = match_time / 960;
        n += cpu_levels_by_match[cpu_difficulty][match_no - 1];
    } else {
        k = match_no - 1;
        if (k > 31)
            k = 31;
        n = cpu_levels_by_match_2[cpu_difficulty][k];
    }
    if (n > 30)
        n = 30;
    if (n != cur->cpu_rank)
        cur->cpu_rank = n;
    if (cur->debug_rank != 0) {
        cur->cpu_rank = cur->debug_rank;
        n = cur->debug_rank;
    }
    cur->level_wait.attack = cpu_levels[n].wait.attack;
    cur->level_wait.nage = cpu_levels[n].wait.nage;
    cur->level_wait.guard = cpu_levels[n].wait.guard;
    cur->level_rate.attack = cpu_levels[n].rate.attack;
    cur->level_rate.nage = cpu_levels[n].rate.nage;
    cur->level_rate.guard = cpu_levels[n].rate.guard;
    cur->level_rate.yoke = cpu_levels[n].rate.yoke;
    cur->level_rate.kaeshi = cpu_levels[n].rate.kaeshi;
    cur->level_rate.cancel = cpu_levels[n].rate.cancel;
    cur->level_rate.gacha = cpu_levels[n].rate.gacha;
    cur->level_rate.ukemi = cpu_levels[n].rate.ukemi;
}

/* Puts what the computer player sees of both fighters into the bits of cpu_flag. */
void cpu_look(void)
{
    unsigned int f, a, w, w2;
    unsigned char c, c2;

    cur->old_cpu_flag = cur->cpu_flag;
    a = g->flag;
    w = g->mot_kind;
    c = g->action.b[0];
    f = cur->cpu_flag & 0x408006;
    if (a & 0x20000000)
        f |= 0x80000000;
    if (a & 0x08000000)
        f |= 0x40000000;
    if ((w & 0x28000) == 0x28000)
        f |= 0x20000000;
    if (w & 0x10000)
        f |= 0x10000000;
    if (w & 8)
        f |= 0x08000000;
    if (c == 0x11)
        f |= 0x04000000;
    if (w & 0x800000)
        f |= 0x02000000;
    if (g->mot_kind2 & 0xC0000)
        f |= 0x01000000;
    if (a & 0x400000)
        f |= 0x00800000;
    w2 = g2->mot_kind;
    c2 = g2->action.b[0];
    if (g->motd_kind & 0x800000) {
        int t = g->mot_coma, lo = g->cancel_first, hi = g->cancel_last;

        if (t >= lo && t <= hi)
            f |= 0x00200000;
    }
    if (w2 & 0x2000) {
        unsigned int n = g->answer;

        if (!(n & 0x80000000)) {
            if (n != 0)
                f |= 0x00100000;
        }
    }
    if (!(w & 0x80000000))
        f |= 0x00080000;
    else if ((g->mot_kind2 & 0x80000) && (signed char)g->nagerenai == 0)
        f |= 0x00080000;
    if ((w & 0x80) || g->mash_presses != 0)
        f |= 0x00040000;
    if ((g->en_flag & 0x1000000) && g->en_dist < 2.4 && cur->down_wait == 0)
        f |= 0x00020000;
    if (g->en_nage_flag & 0xC3000000)
        f |= 0x00010000;
    if (g2->mot_num != (unsigned short)g2->old_mot_num) {
        f |= 0x8000;
        f &= ~0x400000;
    }
    if (g2->motd_kind & 0x800000) {
        if (g2->mot_coma < g2->motd_follow1)
            f |= 0x4000;
        else
            f |= 0x80;
    }
    if (w2 & 0x2000)
        f |= 0x2000;
    if (c2 == 0x15 || c2 == 0x20 || c2 == 0x21 || c2 == 0x2F)
        f |= 0x1000;
    if (g2->flag & 0x20000000)
        f |= 0x800;
    if (w2 & 0x28000)
        f |= 0x400;
    if (w2 & 8)
        f |= 0x200;
    if (c2 == 0x11)
        f |= 0x100;
    if (g->en_flag & 0x80000000)
        f |= 0x40;
    if (c2 == 0x28)
        f |= 0x20;
    if (w2 & 0x40000)
        f |= 0x10;
    if ((w & 0x80000000) && !(f & 0x1000000))
        f |= 1;
    cur->cpu_flag = f;
}

/* Counts the waiting times of the computer player down, and notes for how long it can't act yet. */
void cpu_count_down(void)
{
    int f;
    short v;

    f = cur->cpu_flag;
    v = 0;
    if (f & 1) {
        if (g->down_counter != 0)
            v = g->down_counter;
        else
            v = g->motd_follow2 - g->mot_coma;
    }
    cur->dont_act = v;
    cur->land = (f < 0) ? g->land_time : 0;
    v = cur->wait;
    if (v != 0) {
        cur->wait = --v;
        if (v == 0)
            cpu_end_mode();
        else
            f &= ~6;
    }
    v = cur->backdash;
    if (v != 0)
        cur->backdash = v - 1;
    v = cur->guard_wait;
    if (v != 0)
        cur->guard_wait = v - 1;
    else
        f |= 0x8000;
    v = cur->down_wait;
    if (v != 0)
        cur->down_wait = v - 1;
    cur->cpu_flag = f;
}

/* How likely each kind of answer is now: from the level, the situation and the hits taken. */
void cpu_set_rates(void)
{
    unsigned short a, b, c, e;
    unsigned char i, *p, *q;
    unsigned short *s, *d;
    unsigned short lim = 0xFF;
    unsigned int f;

    cur->rate.attack = cur->level_rate.attack;
    cur->rate.nage = cur->level_rate.nage;
    cur->rate.guard = cur->level_rate.guard;
    cur->rate.yoke = cur->level_rate.yoke;
    cur->rate.kaeshi = cur->level_rate.kaeshi;
    cur->rate.cancel = cur->level_rate.cancel;
    cur->rate.gacha = cur->level_rate.gacha;
    cur->rate.ukemi = cur->level_rate.ukemi;
    f = cur->cpu_flag;
    if (!(f & 1) && !(cur->csw_flag & 4))
        cur->csw_flag |= 1;
    if (match_no > 2) {
        a = cur->rate.attack;
        b = cur->rate.nage;
        if (f & 0x20) {
            a += 0x30;
            b += 0x30;
        }
        if (f & 0x80)
            a += 0x20;
        if (f & 0x9000100)
            a += 0x10;
        if (g2->mot_kind2 & 0x10000)
            b += 0x20;
        if (g->mot_kind & 4) {
            a += 0x20;
            b = 0;
        }
        if (g2->mot_kind & 4)
            b = 0;
        if (g2->action.b[0] == 0x2B && cur->cpu_rank > 0xE) {
            a = 0;
            b += 0x20;
        }
        cur->rate.attack = min(a, lim);
        cur->rate.nage = min(b, lim);
    }
    if (f & 0x20)
        cur->nage_wait = cur->attack_wait = 0;
    c = cur->rate.ukemi;
    if (g->down_combo_cnt != 0)
        c -= g->down_combo_cnt * (cur->cpu_rank << 3);
    cur->rate.ukemi = min(c, lim);
    e = cur->rate.guard;
    if (g->combo_cnt != 0)
        e += g->combo_cnt * (cur->cpu_rank << 3);
    if (g->mot_kind & 4)
        e = 0;
    cur->rate.guard = min(e, lim);
    if (board_switches & 0x80) {
        for (p = ((unsigned char *)&cur->Drate), q = ((unsigned char *)&cur->rate), i = 0; i < 8; i++, p++, q++) {
            if (*p != 0)
                *q = *p;
        }
        for (s = ((unsigned short *)&cur->Dwait), d = ((unsigned short *)&cur->level_wait), i = 0; i < 3; i++, s++, d++) {
            if (*s != 0)
                *d = *s;
        }
    }
}

/* The computer player's 16 modes: what chooses the next one, and what runs the mode. */
Mode cpu_modes[] = {
    {cpu_choose_mode, cpu_mode_none},
    {cpu_choose_mode, cpu_mode_turn},
    {cpu_choose_mode, cpu_mode_forward},
    {cpu_choose_mode, cpu_mode_backward},
    {cpu_choose_mode, cpu_mode_rise},
    {cpu_choose_mode, cpu_mode_attack},
    {cpu_choose_mode, cpu_mode_throw},
    {cpu_choose_mode, cpu_mode_close_in},
    {cpu_choose_mode, cpu_mode_cancel},
    {cpu_choose_mode, cpu_mode_guard},
    {cpu_choose_mode, cpu_mode_dodge},
    {cpu_choose_mode, cpu_mode_recover},
    {cpu_choose_mode, cpu_mode_answer_throw},
    {cpu_choose_mode, cpu_mode_shake},
    {cpu_choose_mode, cpu_mode_face},
    {cpu_choose_mode, cpu_mode_guard_attack},
};

/* Chooses the next mode or runs the present one, then presses the buttons of the sequence. */
void cpu_run_mode(void)
{
    cpu_modes[cur->cpu_mode].choose(cur->cpu_flag);
    if (cur->cpu_flag & 4)
        cpu_modes[cur->cpu_mode].run(cur->cpu_flag);
    cpu_run_sequence();
    g->buttons = cpu_mirror_buttons(cur->csw_level);
}

/* Starts a mode of the computer player. */
int cpu_set_mode(unsigned int a, unsigned int b)
{
    cur->cpu_flag = (a & ~2) | 4;
    cur->cpu_mode = b;
    cur->step = 0;
}

/* An attack of its own has landed or was guarded: ends the mode and all waiting, returns 1. */
signed char cpu_stop_if_attack_landed(void)
{
    if (g2->atk_res & 0x2007) {
        cur->attack_wait = 0;
        cur->nage_wait = 0;
        cur->guard_wait = 0;
        cpu_end_mode();
        cpu_stop_sequence();
        return 1;
    }
    return 0;
}

/* Ends the mode of the computer player; the next one may be chosen. */
void cpu_end_mode(void)
{
    cur->cpu_mode = 0;
    cur->step = 0;
    cur->cpu_flag |= 2;
}

/* Asks the reasons for each mode of the computer player in turn until one is chosen. Other lists
   while it can't act. */
void cpu_choose_mode(int v)
{
    if (cpu_stop_if_attack_landed() != 0)
        return;
    if (v & 1) {
        if (v & 2) {
            v = cpu_try_guard_attack(v);
            if (v & 2) {
                v = cpu_try_rise(v);
                if (v & 2) {
                    v = cpu_try_recover(v);
                    if (v & 2) {
                        v = cpu_try_cancel(v);
                        if (v & 2) {
                            v = cpu_try_answer_throw(v);
                            if (v & 2) {
                                v = cpu_try_shake(v);
                                if (v & 2) {
                                    v = cpu_try_guard(v);
                                }
                            }
                        }
                    }
                }
            }
        }
    } else {
        if (v & 2) {
            v = cpu_try_recover(v);
            if (v & 2) {
                v = cpu_try_turn(v);
                if (v & 2) {
                    v = cpu_try_forward(v);
                    if (v & 2) {
                        v = cpu_try_dodge(v);
                        if (v & 2) {
                            v = cpu_try_guard(v);
                            if (v & 2) {
                                v = cpu_try_throw(v);
                                if (v & 2) {
                                    v = cpu_try_attack(v);
                                    if (v & 2) {
                                        v = cpu_try_face(v);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    cur->cpu_flag = v;
}

/* Chooses mode 1 (furimuki) when the opponent is behind. */
int cpu_try_turn(int x)
{
    if (x & 0x40)
        cpu_set_mode(x, 1);
}

/* Chooses mode 2 (forward) when the opponent is 2.0 away or more and doesn't attack. */
int cpu_try_forward(int flags)
{
    if (flags & 0x01020000) return;
    if (g->en_dist >= 2.0) {
        if (flags & 0x4000) return;
        cpu_set_mode(flags, 2);
    }
}

/* Chooses mode 3 (backward) when the opponent is close. Nothing calls it. */
void cpu_try_backward(int flags)
{
    if (flags & 0x01020000)
        return;
    if (cur->backdash > 0)
        return;
    if (flags & 0x4000)
        return;
    if (g->en_dist < 1.6) {
        if (frame_count & 3)
            return;
        cpu_set_mode(flags, 3);
    }
}

/* Chooses mode 4 (rise) when it lies on the ground. */
int cpu_try_rise(unsigned int x)
{
    if (x & 0x20000000) {
        if (!(x & 0x10000000))
            cpu_set_mode(x, 4);
    }
}

/* Chooses mode 5 (attack) when the opponent is in reach, by chance. */
int cpu_try_attack(int a)
{
    short t;
    float v;
    unsigned int m;

    t = cur->attack_wait;
    v = g->en_dist;
    m = g2->mot_kind;
    if (t != 0) {
        cur->attack_wait = t - 1;
        return a;
    }
    if ((m & 0x18000) == 0x18000) {
        if (g->en_dist > 1.6)
            return a;
    } else {
        if (v > 2.4)
            return a;
    }
    if (g->mot_kind & 0x10000)
        return a;
    if (g->chara == 12 && (g->flag & 0x20000000))
        return a;
    if (cpu_random() < cur->rate.attack)
        a = cpu_set_mode(a, 5);
    else
        cur->attack_wait = (short)cur->level_wait.attack >> 2;
    return a;
}

/* Chooses mode 6 (more than 1.6 away) or 7 when the opponent is close enough for a throw, by
   chance. */
unsigned int cpu_try_throw(unsigned int a)
{
    float d, lim;
    short t = cur->nage_wait;

    if (t != 0) {
        cur->nage_wait = t - 1;
        return a;
    }
    if (a & 0x40)
        return a;
    if (g->nagerenai != 0)
        return a;
    if (g->mot_kind & 0x10000)
        return a;
    if (a & 0x400)
        return a;
    if ((a & 0x4000) && !(g2->mot_kind2 & 0x10000))
        return a;
    d = g->en_dist;
    if (match_no != 8) {
        if (d > 2.0)
            return a;
    } else {
        if ((a & 0x80) || (g2->mot_kind2 & 0x10000))
            lim = 1.8f;
        else
            lim = 1.5f;
        if (d > lim)
            return a;
    }
    if (cpu_random() > cur->rate.nage)
        cur->nage_wait = (short)cur->level_wait.nage >> 2;
    else {
        cur->nage_wait = (short)cur->level_wait.nage;
        if (d > 1.6)
            a = cpu_set_mode(a, 6);
        else
            a = cpu_set_mode(a, 7);
    }
    return a;
}

/* Chooses mode 8 (cancel), by chance, when the opponent's attack comes before its own; from level
   21 on also against a guard shift. */
int cpu_try_cancel(int flags)
{
    unsigned char v;
    short v1, v2;

    v = cpu_random();
    if (v >= cur->rate.cancel)
        return flags;
    if (!(g->motd_kind & 0x800000))
        return flags;
    if (g2->motd_kind & 0x800000) {
        v1 = (short)(g->motd_main - g->mot_coma);
        v2 = (short)(g2->motd_main - g2->mot_coma);
        if (v1 > 0 && v2 > 0 && v1 > v2)
            flags = cpu_set_mode(flags, 8);
    } else {
        if (g2->action.b[0] == 0x2B && cur->cpu_rank > 0x14)
            flags = cpu_set_mode(flags, 8);
    }
    return flags;
}

/* Chooses mode 9 (guard) when an attack is coming, by chance. */
int cpu_try_guard(int flags)
{
    float f;
    unsigned char v;

    if (!(flags & 0x8000))
        return flags;
    if (!(flags & 0x4000))
        return flags;
    if (flags & 0x21020)
        return flags;
    f = g->en_dist;
    if (f > 3.0)
        return flags;
    if (g->chara != 0xC && f > 2.4 && !(g2->weapon_flag & 1) && !(g2->mot_kind & 8))
        return flags;
    v = cpu_random();
    if (v < cur->rate.guard)
        flags = cpu_set_mode(flags, 9);
    else if (g->chara != 0xC) {
        flags &= ~0x8000;
        cur->cpu_flag = flags;
        cur->guard_wait = cur->level_wait.guard;
    }
    return flags;
}

/* Chooses mode 10 (yoke) when the opponent is close, by chance. */
int cpu_try_dodge(int flags)
{
    unsigned int v;
    unsigned char limit;

    if (!(flags & 0x8000))
        return flags;
    if (flags & 0x20000)
        return flags;
    if (g->en_dist > 2.4)
        return flags;
    if (flags & 0x4000) {
        v = cpu_random();
        limit = cur->rate.yoke;
    } else {
        v = cpu_random();
        limit = cur->rate.yoke >> 2;
    }
    if (v < limit)
        flags = cpu_set_mode(flags, 10);
    return flags;
}

/* Chooses mode 11 (ukemi) once during a fall, by chance. */
int cpu_try_recover(int x)
{
    if (!(x & 0x800000))
        return x;
    if (!(x & 0x400000)) {
        x |= 0x400000;
        if (g->down_combo_cnt <= 1) {
            if (cpu_random() < cur->rate.ukemi)
                x = cpu_set_mode(x, 0xB);
        }
    }
    return x;
}

/* Chooses mode 12 (nagekaeshi) while it can answer a throw, by chance. */
int cpu_try_answer_throw(int arg)
{
    int result = arg;
    if (arg & 0x100000) {
        int val = cpu_random();
        unsigned int a = (unsigned char)(val & 0xFF);
        unsigned int b = cur->rate.kaeshi;
        if (a < b) {
            result = cpu_set_mode(arg, 12);
        }
    }
    return result;
}

/* Chooses mode 13 (gacha) while shaking the stick helps. */
int cpu_try_shake(int x)
{
    if (x & 0x40000)
        cpu_set_mode(x, 13);
}

/* Chooses mode 14 (revise) when it stands turned between 30 and 150 degrees away from the opponent.
   */
int cpu_try_face(unsigned int x)
{
    short d;

    if (x & 0x1000040)
        return;
    if (g->mot_kind & 4)
        return;
    d = (short)(g->act_yang - g->en_dir_yang);
    if ((unsigned short)(d + 0x1553) <= 0x2aa6)
        return;
    if ((unsigned short)(d + 0x6aa3) > 0xd546)
        return;
    cpu_set_mode(x, 0xe);
}

/* Chooses mode 15 (ga_kaeshi) after a guard attack of its own, by chance. */
int cpu_try_guard_attack(int v)
{
    if (!(v & 0x2000000))
        return v;
    if (!(g2->mot_kind & 2) && (g->mot_kind & 0x20000000) &&
        (g->motd_kind & 0x840000) == 0x840000) {
        if ((unsigned char)cpu_random() < cur->rate.kaeshi)
            v = cpu_set_mode(v, 15);
    }
    return v;
}

/* Mode 0 (no_act). */
void cpu_mode_none(void)
{
    cpu_end_mode();
}

/* Mode 1 (furimuki): turns round, or attacks at once. */
void cpu_mode_turn(unsigned int flags)
{
    unsigned char r;

    if (g->en_dist < 2.0 && (!(flags & 0x4000) || g2->motd_follow1 - g2->mot_coma > 15)) {
        r = cpu_random();
        if (r < cur->rate.attack) {
            cpu_pick_sequence((int)cpu_attacks_foe_behind[g->chara].list,
                              cpu_attacks_foe_behind[g->chara].count);
            cur->cpu_mode = 5;
            cur->step = 1;
            goto done;
        }
    }
    cpu_start_sequence(0x295, 0);
    cpu_end_mode();
done:
    ;
}

/* Mode 2 (forward): dashes forward until the opponent is in reach or attacks. */
void cpu_mode_forward(int flags)
{
    float v;
    unsigned char r;

    if (cur->step != 0) {
        v = g->en_dist;
        if ((flags & 0x4000) || v < 2.0 || (cur->csw_flag & 1)) {
            cpu_stop_sequence();
            cpu_end_mode();
        } else if (v < 2.4) {
            r = cpu_random();
            if (r < cur->rate.attack) {
                cpu_stop_sequence();
                cpu_set_mode(flags, 5);
            }
        }
    } else {
        cpu_start_sequence(0x294, 0);
        cur->step = 1;
    }
}

/* Mode 3 (backward): a step back. */
void cpu_mode_backward(void)
{
    cur->backdash = 0x40;
    cpu_start_sequence(0x296, 0);
    cpu_end_mode();
}

/* Mode 4 (rise): one of six ways to get up. */
void cpu_mode_rise(void)
{
    if (g->action.b[0] != 11) {
        cpu_end_mode();
    } else if (g->step <= 3 && (cur->csw_flag & 1)) {
        cpu_start_sequence(cpu_rise_sequences[cpu_random() & 7], 0);
    }
}

/* Mode 5 (attack): picks a sequence of attacks by what both are doing. The count is passed as a whole
   number here, while cpu_mode_turn passes it as the short that cpu_pick_sequence takes; one declaration
   cannot give both, so these calls say it with a cast. */
void cpu_mode_attack(unsigned int f)
{
    switch ((signed char)cur->step) {
    case 1:
        if ((cur->csw_flag & 1) && !(f & 1)) {
            cpu_stop_sequence();
            cpu_end_mode();
        } else if (f & 0x40) {
            cpu_set_mode(f, 8);
        }
        break;
    case 0:
        if (f & 1)
            return;
        if (g->mot_kind & 8) {
            cpu_start_sequence(cpu_run_sequences[frame_count & 7], 0);
            cur->step++;
            cur->attack_wait = cur->level_wait.attack;
        }
        if (cur->csw_flag & 1) {
            if (g->mot_kind & 4) {
                if (f & 0x40)
                    ((int (*)(unsigned short **table,
                        int n))cpu_pick_sequence)(cpu_stance_foe_behind[g->chara].list,
                                      cpu_stance_foe_behind[g->chara].count);
                else
                    ((int (*)(unsigned short **table,
                        int n))cpu_pick_sequence)(cpu_attacks_stance[g->chara].list,
                        cpu_attacks_stance[g->chara].count);
            } else if (f & 0x20000) {
                if (g2->land_time > 10)
                    return;
                cur->down_wait = 0x80;
                if (g->en_dist > 2.0 && g->chara != 0xC)
                    cpu_start_sequence(0x63, 0);
                else
                    ((int (*)(unsigned short **table,
                        int n))cpu_pick_sequence)(cpu_attacks_foe_down[g->chara].list,
                                      cpu_attacks_foe_down[g->chara].count);
            } else if ((g->flag & 0x800000) && (f & 0x4000)) {
                ((int (*)(unsigned short **table,
                    int n))cpu_pick_sequence)(cpu_attacks_crouching[g->chara].list,
                                  cpu_attacks_crouching[g->chara].count);
            } else if (g->flag & 0x20000000) {
                if (!(f & 0x800) && g->land_time > 0x13)
                    return;
                ((int (*)(unsigned short **table, int n))cpu_pick_sequence)(cpu_attacks_air[g->chara].list,
                    cpu_attacks_air[g->chara].count);
            } else if (f & 0x800) {
                cpu_end_mode();
                return;
            } else if (f & 0x4000) {
                ((int (*)(unsigned short **table,
                    int n))cpu_pick_sequence)(cpu_attacks_foe_attacks[g->chara].list,
                                  cpu_attacks_foe_attacks[g->chara].count);
            } else {
                ((int (*)(unsigned short **table, int n))cpu_pick_sequence)(cpu_attacks[g->chara].list,
                    cpu_attacks[g->chara].count);
            }
            cur->step++;
            cur->attack_wait = cur->level_wait.attack;
        }
        break;
    }
}

/* Mode 7 (nage): dashes forward until a throw is possible, then mode 6. */
void cpu_mode_close_in(unsigned int flags)
{
    float x;

    if (cur->step) {
        x = g->en_dist;
        if (x > 2.4) {
            cpu_end_mode();
            cpu_stop_sequence();
        } else if ((flags & 0x10000) || (x < 1.8 && (g->en_tnge_flag & 0xC3000000))) {
            cpu_set_mode(flags, 6);
            cpu_stop_sequence();
        } else if ((flags & 0x4000) && cur->cpu_rank > 5 && cpu_random() < cur->rate.guard) {
            cpu_set_mode(flags, 9);
            cpu_stop_sequence();
        } else if (cur->csw_flag & 1) {
            cpu_end_mode();
        }
    } else {
        cpu_start_sequence(0x294, 0);
        cur->step = 1;
    }
}

/* Mode 6 (dash_nage): picks a throw. */
void cpu_mode_throw(void)
{
    signed char a = g->chara;
    signed char b = cur->cpu_rank << 2;
    int i = a;
    unsigned short **table;
    int n;

    if (cur->step == 1) {
        int n = g->action.w;

        if (cur->csw_flag & 4)
            return;
        if ((n & 0x3F000000) && g->mot_coma < g->motd_follow2)
            return;
        cpu_stop_sequence();
        cpu_end_mode();
        return;
    }
    if (g2->action.b[0] == 0x2B && g2->mot_coma < g2->motd_follow1 - 5)
        return;
    if (g2->en_flag < 0) {
        if (g2->flag & 0x800000) {
            table = cpu_back_throws_crouches[a].list;
            n = cpu_back_throws_crouches[a].count;
        } else {
            table = cpu_back_throws[a].list;
            n = cpu_back_throws[a].count;
        }
    } else if (cpu_random() < b) {
        if (g2->flag & 0x800000) {
            table = cpu_throws_foe_crouches[a].list;
            n = cpu_throws_foe_crouches[a].count;
        } else {
            table = cpu_throws[a].list;
            n = cpu_throws[a].count;
        }
    } else {
        table = cpu_throws[i].list;
        n = cpu_throws[i].count;
    }
    cpu_pick_sequence(table, n);
    cur->step++;
    cur->nage_wait = cur->level_wait.nage;
}

/* Mode 8 (cancel): breaks off its own attack and guards. */
void cpu_mode_cancel(void)
{
    if (cur->step == 0) {
        cpu_stop_sequence();
        cur->step = 1;
    } else {
        cpu_start_sequence(0x170, 0);
        cpu_end_mode();
    }
}

/* Mode 9 (guard): guards standing or crouching, by the height of the attack. */
void cpu_mode_guard(unsigned int flags)
{
    if (flags & 0x1020)
        goto fail;
    if (!(flags & 0x4000))
        goto fail;
    if (!(flags & 0x8000)) {
fail:
        cpu_end_mode();
        return;
    }
    cpu_stop_sequence();
    if (flags & 0x40) {
        cpu_set_mode(flags, 1);
        return;
    }
    switch (g2->attk_point) {
    case 2: case 5: case 6:
        cur->guard_no = 0x172;
        cpu_start_sequence(0x172, 0);
        break;
    case 0:
        if (cur->guard_no == 0x172) {
            cur->guard_no = 0x172;
            cpu_start_sequence(0x172, 0);
        } else if (!(cpu_random() & 3)) {
            cur->guard_no = 0x172;
            cpu_start_sequence(0x172, 0);
        } else {
            cur->guard_no = 0x170;
            cpu_start_sequence(0x170, 0);
        }
        break;
    default:
        cur->guard_no = 0x170;
        cpu_start_sequence(0x170, 0);
        break;
    }
}

/* Mode 10 (yoke): ducks under a high attack, jumps over a low one if there is time, and guards
   against all others. */
void cpu_mode_dodge(int flags)
{
    short d;
    unsigned char v;

    if (flags & 0x4000) {
        v = g2->attk_point;
        if (g->action.b[0] != 0xf) {
            switch (v) {
            case 0:
            case 7:
                cpu_start_sequence(0x299, 0);
                cpu_end_mode();
                break;
            case 2:
            case 5:
            case 6:
                d = g2->motd_main - g2->mot_coma;
                if (d > 6 && g->en_dist < 1.6) {
                    cpu_start_sequence(0x2a1, 0);
                    cpu_end_mode();
                } else {
                    cpu_set_mode(flags, 9);
                }
                break;
            case 1:
            case 3:
            case 4:
                cpu_set_mode(flags, 9);
                break;
            }
            return;
        }
    }
    cpu_end_mode();
    cpu_stop_sequence();
}

/* Mode 11 (ukemi): the buttons for landing well. */
void cpu_mode_recover(int f)
{
    short n;
    int near;

    if (!(f & 0x800000)) {
        cpu_end_mode();
        cpu_stop_sequence();
        return;
    }
    switch ((signed char)cur->step) {
    case 0:
        if (cur->cpu_rank > 0x10 || cpu_difficulty > 2) {
            near = 0;
            if (g->land_time < g->fall_in_air || (!(g->flag & 0x10000000) && g->pos.y < 1.4))
                near = 1;
            if (near && !(g->en_dist > 2.4) && (f & 0x4000) && g2->attk_point == 4) {
                if ((short)g->en_dir_yang > 0)
                    n = (frame_count & 1) ? 0x281 : 0x282;
                else
                    n = (frame_count & 1) ? 0x281 : 0x278;
            } else
                n = cpu_recover_sequences[frame_count & 7];
        } else {
            if (g->land_time < 0x14 && g->fall_least > g->land_time && (frame_count & 1)) {
                cur->step = 2;
                return;
            }
            n = cpu_recover_sequences[frame_count & 7];
        }
        if (n != 0)
            cpu_start_sequence(n, 0);
        cur->step = 1;
        break;
    case 1:
        if (cur->csw_flag & 1)
            cpu_end_mode();
    case 2:
        if (g->land_time <= g->fall_least + 1) {
            cpu_start_sequence(cpu_recover_sequences[frame_count & 7], 0);
            cur->step = 1;
        }
        break;
    }
}

/* Mode 12 (nagekaeshi): one of eight ways to get out of a throw. */
void cpu_mode_answer_throw(void)
{
    if (cur->csw_flag & 1) {
        cpu_start_sequence(cpu_answer_sequences[frame_count & 7], 0);
        cpu_end_mode();
    }
}

/* Mode 13 (gacha): mashes forward or punch, as often as the rate for the level allows. Two calls,
   merged by the jump optimizer: a ?: or an if/else setting one value is turned into masks (neg,
   andi., ori) instead of the branch. */
void cpu_mode_shake(int a)
{
    if (!(a & 0x40000)) {
        cpu_end_mode();
    } else if (cur->csw_flag & 1) {
        if (cpu_random() < cur->rate.gacha) {
            if (frame_count & 1)
                cpu_start_sequence(0x291, 0);
            else
                cpu_start_sequence(1, 0);
        }
    }
}

/* Mode 14 (revise): a short guard turns it to the opponent. */
void cpu_mode_face(void)
{
    void *p = cpu_start_sequence(0x170, 0);

    cpu_end_mode();
}

/* Mode 15 (ga_kaeshi): another guard attack, by what the opponent strikes with: against the kinds
   2, 5 and 6 one for each fighter, otherwise one of four. The test is a switch: its compare tree
   (2, then the range 5..6) is not what an if chain gives. */
void cpu_mode_guard_attack(void)
{
    int v;

    switch (g2->attk_point) {
    case 2:
    case 5:
    case 6:
        v = cpu_low_guard_attacks[g->chara];
        break;
    default:
        v = cpu_guard_attacks[g->chara][cpu_random() & 3];
        break;
    }
    cpu_start_sequence(v, 0);
    cpu_end_mode();
}

/* Starts one of the n sequences of a list, by chance. */
int cpu_pick_sequence(unsigned short **table, short n)
{
    int v;
    short r;
    unsigned short *e;

    v = cpu_random() & 0xFF;
    r = v % n;

    if (board_switches & 0x80) {
        if (r >= n)
            for (;;) ;
    } else {
        if (r >= n)
            r = 0;
    }

    cur->waza_num = r;
    e = table[r];
    return cpu_start_sequence(e[0], e);
}

/* Starts a sequence of buttons; the list names up to three that follow it. */
void *cpu_start_sequence(short a, int b)
{
    cur->csw_flag = 2;
    cur->csw_level = 0;
    cur->csw_point = 0;
    cur->csw_timer = 0;
    cur->waza_no = a;
    cur->waza_org = a;
    cur->csw_tbl = b;
    cur->csw_ptr = 0;
    if (b != 0)
        cur->csw_flag |= 0x10;
}

/* Stops the sequence of buttons. The order of the statements was found by search: the scheduler,
   not the order of the stores, gives it away (li r9,0 sits before the first store). */
void cpu_stop_sequence(void)
{
    cur->csw_flag = 1;
    cur->waza_no = 0;
    cur->waza_org = 0;
    cur->csw_level = 0;
    cur->csw_point = 0;
    cur->csw_timer = 0;
    cur->csw_tbl = 0;
    cur->csw_ptr = 0;
}

/* One frame of the sequence: holds the buttons of a step for its time, then takes the next. */
void cpu_run_sequence(void)
{
    int f = cur->csw_flag;
    unsigned char a = cur->csw_level;
    signed char b = cur->csw_point;
    unsigned char c = cur->csw_timer;
    unsigned char out[2];
    short t;
    int n;

    if (!(f & 6)) {
        cpu_stop_sequence();
        return;
    }
    if (f & 0x20) {
        if (g->chara == 0xC) {
            if (cur->csw_level != 0) {
                cpu_press(0, 1);
                return;
            }
        } else {
            if (cur->cpu_flag & 1) {
                cpu_press(0, 1);
                return;
            }
        }
        f &= ~0x20;
        f |= 2;
    }
    if (f & 2) {
        n = b;
        f &= ~2;
        f |= 4;
        t = cur->waza_no;
        cur->csw_flag = f;
        if (t == 0 || t > 0x2AB)
            cur->waza_no = 1;
    } else {
        if (c != 0) {
            cpu_press(a, c);
            return;
        }
        n = b + 1;
        cur->csw_point = n;
    }
    cpu_read_step(n, out);
    if (cur->csw_flag & 8) {
        cpu_stop_sequence();
        return;
    }
    cpu_press(out[0], out[1]);
}

/* Sets the buttons the computer player holds and for how many frames. */
void cpu_press(unsigned char a, signed char b)
{
    cur->csw_level = a;
    cur->csw_timer = b - 1;
}

/* Reads a step of the sequence; at its end goes on to the next of the list. */
void cpu_read_step(signed char i, unsigned char *out)
{
    unsigned char a, b;
    short v;
    short n;
    short *p;

    if (i > 15) {
        cur->csw_flag |= 8;
        return;
    }
    n = cur->waza_no;
    a = sequence_buttons[n][i];
    b = sequence_frames[n][i];
    if (a == 0xFF || b == 0) {
        if (!(cur->csw_flag & 0x10)) {
            cur->csw_flag |= 8;
            return;
        }
        cur->csw_ptr++;
        cur->csw_point = 0;
        cur->csw_flag |= 0x20;
        if (cur->csw_ptr > 3) {
            cur->csw_flag |= 8;
            return;
        }
        p = cur->csw_tbl;
        v = p[cur->csw_ptr];
        if (v == 0) {
            cur->csw_flag |= 8;
            return;
        }
        cur->waza_no = v;
        a = 0;
        b = 1;
    }
    out[0] = a;
    out[1] = b;
}

/* A random number from 0 to 255. */
unsigned char cpu_random(void)
{
    return random_hash();
}

/* Changes left and right for a fighter who stands the other way round. */
unsigned char cpu_mirror_buttons(unsigned char x)
{
    if (g->flag & 0x40000000) {
        if (x & 0xC0)
            return x ^ 0xC0;
    }
    return x;
}
