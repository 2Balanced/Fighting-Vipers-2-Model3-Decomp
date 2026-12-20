/* FUNC 0x389A0 0x218 */
#include "player.h"

extern int D_11F04C, D_58FD5C;
extern unsigned char D_58145F, D_58145A, D_58FD99;
extern Player *D_7511C, *D_75120;
extern void draw_fighter_names(void), draw_round_timer(void), draw_energy_bars(void), draw_total_time(void),
    draw_round_marks(void);
extern void draw_stage_number(void), draw_survival_round(void), draw_survival_line(void),
    draw_streak_line(void), draw_join_line(void), draw_super_ko_signs(void);
extern void draw_body_figures(void), draw_winner(void), draw_judgement(void), draw_replay(void),
    draw_match_title(void), draw_round_number(void);
extern void draw_shake_stick(unsigned char), erase_shake_stick(unsigned char);

/* Draws the parts of the status display that the bits of D_58FD5C ask for. */
void draw_fight_status(void)
{
    if ((D_11F04C & 0x80) || (D_58FD5C & 0x2000))
        return;
    if (D_58FD5C & 1)
        draw_fighter_names();
    if (D_58FD5C & 2)
        draw_round_timer();
    if (D_58FD5C & 4)
        draw_energy_bars();
    if (D_58FD5C & 0x10)
        draw_total_time();
    if (D_58FD5C & 8)
        draw_round_marks();
    if (D_58FD5C & 8) {
        if (D_58145F == 0)
            draw_stage_number();
        else
            draw_survival_round();
    }
    if (D_58FD5C & 0x20) {
        if (D_58145F != 0) {
            draw_survival_line();
        } else {
            if (D_58145A == 3)
                draw_streak_line();
            else
                draw_join_line();
            draw_super_ko_signs();
        }
    }
    if (D_58FD5C & 4)
        draw_body_figures();
    if (D_58FD5C & 0x80)
        draw_winner();
    if (D_58FD5C & 0x100)
        draw_judgement();
    if (D_58FD5C & 0x200)
        draw_replay();
    if (D_58FD5C & 0x4000) {
        if (D_58145F == 0)
            draw_match_title();
    }
    if (D_58FD5C & 0x400)
        draw_round_number();
    if (D_58FD99 == 0xC) {
        if ((D_7511C->mot_kind & 0x80) || D_7511C->mash_presses > 0 || (D_7511C->mot_kind & 0x18000) == 0x8000)
            draw_shake_stick(0);
        else
            erase_shake_stick(0);
        if ((D_75120->mot_kind & 0x80) || D_75120->mash_presses > 0 || (D_75120->mot_kind & 0x18000) == 0x8000)
            draw_shake_stick(1);
        else
            erase_shake_stick(1);
    }
}
