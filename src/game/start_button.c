/* FUNC 0x71D3C 0x720 */

/* The start buttons and the credits */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned int debug_switches, main_mode_mask, sub_mode_mask, *player0_ptr, *player1_ptr, win_streak;
extern unsigned int *entry1_ptr, *entry2_ptr, game_flags;
extern unsigned char survival_mode, who_plays, vs_finish, compared_never_written_1, compared_never_written_2;
extern unsigned char last_player;
extern unsigned char last_player_before, chute_type, bonus_remain1, bonus_remain2;
extern int entry_timer, buttons_held, buttons_pressed;

extern void sound_queue();
extern unsigned char credit_take(unsigned char, int, int);

void start_button_continue(void);
void start_button_begin(void);
void start_button_join(void);
void start_button_take(void);
void credit_continue(unsigned char);
void credit_continue_vs(unsigned char);
void credit_begin(unsigned char n);
void credit_join(unsigned char a);

/* May somebody start now? Goes by the main mode. */
void start_buttons_step(void)
{
    unsigned int flags;

    if ((debug_switches & 0x24000000) || survival_mode)
        return;
    flags = main_mode_mask;
    if (!(flags & 0x3FC00000))
        return;
    if ((flags & 0x3000000) && (sub_mode_mask & 0x78000))
        return;
    if (flags & 0xC00000) {
        start_button_continue();
        return;
    }
    if (flags & 0x30000000) {
        start_button_begin();
        return;
    }
    if (flags & 0xC000000) {
        if (entry_timer > 0)
            start_button_begin();
        return;
    }
    start_button_join();
}

/* During a game: the other player may join. */
void start_button_join(void)
{
    unsigned int a = *player0_ptr | *player1_ptr;
    unsigned int f = game_flags;
    int mode = who_plays;
    unsigned int m = main_mode_mask;
    unsigned int n = sub_mode_mask;

    if ((a & 0x4000000) && !(m & 0x3000000))
        return;
    if (f & 8)
        return;
    if (mode == 3) {
        if (vs_finish != 0 && vs_finish >= win_streak)
            return;
        if (compared_never_written_1 != compared_never_written_2) {
            if (n != 0)
                return;
        }
    } else if (mode != 0) {
        if (!((*entry1_ptr | *entry2_ptr) & 2))
            return;
    }
    start_button_take();
}

/* At CONTINUE and at the end: go on, or a new game. */
void start_button_continue(void)
{
    int a = game_flags;
    unsigned char m = who_plays;
    int b = buttons_pressed;
    int c = *entry1_ptr;
    int d = *entry2_ptr;

    if (m == 1) {
        if ((b & 0x10) && !(c & 2) && !(a & 0x20000000))
            credit_continue(1);
    } else if (m == 2) {
        if ((b & 0x20) && !(d & 2) && !(a & 0x10000000))
            credit_continue(2);
    } else if (m == 3) {
        int same = compared_never_written_1 == compared_never_written_2;

        if (last_player == 1 && !(b & 0x10)) {
            if (same) {
                if (!(c & 0xE) && !(a & 0x20000000))
                    credit_continue_vs(1);
            } else
                start_button_take();
        } else if (last_player == 2 && !(b & 0x20)) {
            if (!same)
                start_button_take();
            else if (!(*entry2_ptr & 0xE) && !(a & 0x10000000))
                credit_continue_vs(2);
        }
    }
}

/* Start of the player who isn't playing: joins. */
void start_button_take(void)
{
    unsigned int a = buttons_pressed;
    unsigned int b = game_flags;

    if ((a & 0x10) && !(b & 0x20000000) && !(*entry1_ptr & 0xe))
        credit_join(1);
    else if ((a & 0x20) && !(b & 0x10000000) && !(*entry2_ptr & 0xe))
        credit_join(2);
}

/* Start during the attract mode and the choice of the fighter. */
void start_button_begin(void)
{
    unsigned int a = buttons_pressed;
    unsigned int b = game_flags;

    if ((a & 0x10) && !(b & 0x20000000) && !(*entry1_ptr & 0xe)) {
        if (last_player == 2)
            credit_join(1);
        else
            credit_begin(1);
    } else if ((a & 0x20) && !(b & 0x10000000) && !(*entry2_ptr & 0xe)) {
        if (last_player == 1)
            credit_join(2);
        else
            credit_begin(2);
    }
}

/* Takes a credit for going on. last_player is the player who began, went on or won
   last. */
void credit_continue(unsigned char key)
{
    if (credit_take(key, 0, 1)) {
        unsigned char old = last_player;
        last_player = key;
        last_player_before = old;
        if (key == 1)
            game_flags |= 0x20000000;
        else
            game_flags |= 0x10000000;
    }
}

/* Takes a credit for a new game; with punch, kick and guard held it is the survival mode. */
void credit_begin(unsigned char n)
{
    unsigned char old;

    if (credit_take(n, 0, 0) != 0) {
        sound_queue(0xA02E24);
        old = last_player;
        last_player = n;
        last_player_before = old;
        if (n == 1) {
            bonus_remain1 = 0;
            game_flags |= 0x20000000;
            if (chute_type != 1)
                bonus_remain2 = 0;
            if ((game_flags & 4) && (buttons_pressed & 0x10) && (buttons_held & 0x700) == 0x700)
                survival_mode = n;
        } else {
            bonus_remain2 = 0;
            game_flags |= 0x10000000;
            if (chute_type != 1)
                bonus_remain1 = 0;
            if ((game_flags & 4) && (buttons_pressed & 0x20) && (buttons_held & 0x70000) == 0x70000)
                survival_mode = n;
        }
    }
}

/* Takes a credit for going on after a match between two. */
void credit_continue_vs(unsigned char a)
{
    if (credit_take(a, 0, 1)) {
        if (a == 1)
            game_flags |= 0x20000000;
        else
            game_flags |= 0x10000000;
    }
}

/* Takes a credit for joining. */
void credit_join(unsigned char a)
{
    if (credit_take(a, 0, 0)) {
        sound_queue(0xA02E24);
        if (a == 1) {
            bonus_remain1 = 0;
            game_flags |= 0x20000000;
            if (chute_type == 1) return;
            bonus_remain2 = 0;
        } else {
            bonus_remain2 = 0;
            game_flags |= 0x10000000;
            if (chute_type == 1) return;
            bonus_remain1 = 0;
        }
    }
}
