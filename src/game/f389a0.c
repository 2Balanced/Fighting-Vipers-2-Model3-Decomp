/* FUNC 0x389A0 0x218 */
#include "player.h"

extern int config_flags, game_para_disp;
extern unsigned char survival_mode, who_plays, sub_mode;
extern Player *player0_ptr, *player1_ptr;
extern void draw_fighter_names(void), draw_round_timer(void), draw_energy_bars(void), draw_total_time(void),
    draw_round_marks(void);
extern void draw_stage_number(void), draw_survival_round(void), draw_survival_line(void),
    draw_streak_line(void), draw_join_line(void), draw_super_ko_signs(void);
extern void draw_body_figures(void), draw_winner(void), draw_judgement(void), draw_replay(void),
    draw_match_title(void), draw_round_number(void);
extern void draw_shake_stick(unsigned char), erase_shake_stick(unsigned char);

/* Draws the parts of the status display that the bits of game_para_disp ask
   for. */
void draw_fight_status(void)
{
    if ((config_flags & 0x80) || (game_para_disp & 0x2000))
        return;
    if (game_para_disp & 1)
        draw_fighter_names();
    if (game_para_disp & 2)
        draw_round_timer();
    if (game_para_disp & 4)
        draw_energy_bars();
    if (game_para_disp & 0x10)
        draw_total_time();
    if (game_para_disp & 8)
        draw_round_marks();
    if (game_para_disp & 8) {
        if (survival_mode == 0)
            draw_stage_number();
        else
            draw_survival_round();
    }
    if (game_para_disp & 0x20) {
        if (survival_mode != 0) {
            draw_survival_line();
        } else {
            if (who_plays == 3)
                draw_streak_line();
            else
                draw_join_line();
            draw_super_ko_signs();
        }
    }
    if (game_para_disp & 4)
        draw_body_figures();
    if (game_para_disp & 0x80)
        draw_winner();
    if (game_para_disp & 0x100)
        draw_judgement();
    if (game_para_disp & 0x200)
        draw_replay();
    if (game_para_disp & 0x4000) {
        if (survival_mode == 0)
            draw_match_title();
    }
    if (game_para_disp & 0x400)
        draw_round_number();
    if (sub_mode == 0xC) {
        if ((player0_ptr->mot_kind & 0x80) || player0_ptr->mash_presses > 0 ||
            (player0_ptr->mot_kind & 0x18000) == 0x8000)
            draw_shake_stick(0);
        else
            erase_shake_stick(0);
        if ((player1_ptr->mot_kind & 0x80) || player1_ptr->mash_presses > 0 ||
            (player1_ptr->mot_kind & 0x18000) == 0x8000)
            draw_shake_stick(1);
        else
            erase_shake_stick(1);
    }
}
