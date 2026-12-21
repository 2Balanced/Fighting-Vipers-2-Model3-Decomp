/* FUNC 0x6FC94 0x6CC */

/* Bookkeeping: what the game counts while it runs */

#include "book.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Player *player0_ptr, *player1_ptr;
extern unsigned char who_plays, champion, survival_mode, match_no, stage_no, main_mode, round_end;
extern unsigned char round_winner, super_ko_option, play_time_on[2];
extern int game_frame_vs, game_timer;
extern unsigned int main_mode_mask, game_time_copy, game_flags;
extern int win_streak;
extern Fights vs_diagram[];
extern Bookkeeping bookkeep;
extern int play_time[2];

extern void bookkeep_save_vs_diagram(void);

void count_vs_result(void);
void count_game_time(void);
void count_round_time(unsigned int n);
void note_victory_streak(unsigned char c);
void player_clear_play_time(unsigned char i);

/* Bookkeeping: a match begins; counts the games and the fighters chosen. */
void count_game(void)
{
    Player *a = player0_ptr, *b = player1_ptr;

    switch (who_plays) {
    case 1:
        bookkeep.chosen_1p[a->chara]++;
        bookkeep.games_1p++;
        play_time_on[0] = 1;
        break;
    case 2:
        bookkeep.chosen_1p[b->chara]++;
        bookkeep.games_1p++;
        play_time_on[1] = 1;
        break;
    case 3:
        if (champion != 1)
            bookkeep.chosen_vs[a->chara]++;
        if (champion != 2)
            bookkeep.chosen_vs[b->chara]++;
        play_time_on[0] = 1;
        play_time_on[1] = 1;
        bookkeep.games_vs++;
        break;
    case 0:
    default:
        break;
    }
}

/* Bookkeeping: a stage is played against the computer. */
void count_stage(void)
{
    int idx;

    if (who_plays - 1 > 1u)
        return;
    if (survival_mode != 0)
        return;
    if (match_no == 8)
        idx = 0x1F;
    else
        idx = stage_no;
    bookkeep.stages[idx]++;
}

/* Bookkeeping: a round between two players is over. */
void count_round(void)
{
    if (who_plays == 3) {
        count_vs_result();
        count_round_time(game_frame_vs - game_timer);
    }
}

/* Bookkeeping: a match is over; the winner's wins in a row may be a record. */
void count_match(void)
{
    switch (champion) {
    case 0:
        player_clear_play_time(0);
        player_clear_play_time(1);
        break;
    case 1:
        player_clear_play_time(1);
        note_victory_streak(0);
        break;
    case 2:
        player_clear_play_time(0);
        note_victory_streak(1);
        break;
    }
}

/* Bookkeeping: a game is over. Two calls in the source: one call with a computed 0/1 compiles
   branch-free. */
void count_game_over(void)
{
    if (who_plays == 1)
        player_clear_play_time(0);
    else
        player_clear_play_time(1);
    count_game_time();
}

/* Bookkeeping: somebody goes on after a defeat. */
void count_continue(void)
{
    int idx;

    if (who_plays - 1u > 1)
        return;
    if (match_no == 8)
        idx = 0x1F;
    else
        idx = stage_no;
    bookkeep.continues[idx]++;
}

/* Nothing, and nothing calls it or points to it. It lies between count_continue and count_frame.
   An empty function between two of one subject was most likely a hook of that subject whose body
   was compiled out. */
void empty_after_count_continue(void)
{
}

/* Bookkeeping: one more frame, by who plays. */
void count_frame(void)
{
    Bookkeeping *r;

    if (main_mode_mask & 0xC00)
        return;
    r = &bookkeep;
    r->total_time++;
    if (main_mode <= 3)
        return;
    if (main_mode_mask & 0x3000000) {
        switch (who_plays) {
        case 1:
        case 2:
            r->time_1p++;
            break;
        case 3:
            r->time_vs++;
            break;
        }
        if (play_time_on[0] != 0)
            play_time[0]++;
        if (play_time_on[1] != 0)
            play_time[1]++;
    } else {
        r->time_idle++;
    }
}

/* Forgets how long a player has played. */
void player_clear_play_time(unsigned char i)
{
    play_time[i] = 0;
    play_time_on[i] = 0;
}

/* Keeps the wins in a row of a fighter if they are a record. */
void note_victory_streak(unsigned char c)
{
    Player *p = c ? player1_ptr : player0_ptr;

    if (bookkeep.best_streak[p->chara] < win_streak)
        bookkeep.best_streak[p->chara] = win_streak;
}

/* Sorts a game into the 32 steps of 30 seconds, and once more if it was won. */
void count_game_time(void)
{
    unsigned char i;
    unsigned int value;
    unsigned int limit = game_time_copy;
    int flag = (game_flags & 8) != 0;

    for (i = 0, value = 0x780; i <= 0x20; i++, value += 0x780) {
        if (value >= limit || i == 0x1f) {
            bookkeep.games_by_time[i]++;
            if (flag) bookkeep.won_by_time[i]++;
            i = 0x20;
        }
    }
}

/* Bookkeeping: how long a round between two players took. Counts it among the times of 0x80 ticks
   each; all from the 32nd on go there. The loop ends by setting i to 32. The limit is a loop
   variable of its own: the compiler does not strength-reduce (i + 1) * 0x80 once i is assigned in
   the loop, so a separate li/addi 0x80 counter is written as one. */
void count_round_time(unsigned int n)
{
    unsigned char i;
    unsigned int lim;

    bookkeep.total += n;
    for (i = 0, lim = 0x80; i <= 32; i++, lim += 0x80) {
        if (n <= lim || i == 31) {
            bookkeep.round_times[i]++;
            i = 32;
        }
    }
}

/* VS DIAGRAM: who fought whom, who won and how. */
void count_vs_result(void)
{
    unsigned char a = player0_ptr->chara;
    unsigned char b = player1_ptr->chara;
    int w, l;

    vs_diagram[a].fights[b]++;
    vs_diagram[b].fights[a]++;
    if (round_winner == 2) {
        vs_diagram[a].draws++;
        vs_diagram[b].draws++;
    } else {
        if (round_winner == 0) {
            w = a;
            l = b;
        } else {
            w = b;
            l = a;
        }
        vs_diagram[w].won[l]++;
        vs_diagram[l].lost[w]++;
        switch (round_end) {
        case 0:
            (vs_diagram + w)->wins_ko = vs_diagram[w].wins_ko + 1;
            break;
        case 2:
            vs_diagram[w].wins_time++;
            break;
        case 3:
            if (super_ko_option != 0)
                vs_diagram[w].wins_sko2++;
            else
                vs_diagram[w].wins_sko1++;
            break;
        default:
            (vs_diagram + w)->wins_ko = vs_diagram[w].wins_ko + 1;
            break;
        }
    }
    bookkeep_save_vs_diagram();
}
