/* FUNC 0x380F4 0xAC4 */
/* RODATA 0xA0F80 */
/* DATA 0x2742E4 */

/* What the game runs and draws in each main mode */

#include "task.h"
#include "camera.h"
#include "player.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef void (*Fn)(void);

extern char cursor_text[], *main_mode_name, *sub_mode_name;
extern int irq_interval_ticks, irq_length_ticks, frame_delay_ticks, frame_length_ticks, irq_last_start;
extern int irq_start, irq_end, frame_end, layer_priority, fight_tiles_requested, config_flags;
extern int tile_colors_requested;
extern unsigned int frame_start, debug_switches, sub_mode_mask, game_para_disp;
extern unsigned char main_mode, country, text_layer[], sub_mode, billboard_request, sko_glow_step;
extern unsigned char survival_mode, rank_glow_step, round_end, over_colors_loaded, name_colors_loaded;
extern unsigned char who_plays;
extern Camera *camera_ptr;
extern Player *player0_ptr, *player1_ptr;

extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void clear_layers_0_2(void);
extern void load_adv_tiles(void);
extern void tilemap_set_tile_0_empty(void);
extern void draw_sega_logo(void);
extern void clear_text_layer(void);
extern void draw_title(void);
extern void draw_advisory(void);
extern void clear_layer_2_copy(void);
extern void adv_next_page(void);
extern void adv_draw_page(void);
extern void draw_adv_credits(void);
extern void load_select_tiles(void);
extern void draw_select_names(void);
extern void draw_select_credits(void);
extern void tilemap_set_tile_0_filled(void);
extern void load_continue_tiles(void);
extern void draw_continue(void);
extern void draw_viper_rank(void);
extern void draw_challenger_comes(void);
extern void load_name_tiles(void);
extern void load_over_tiles(void);
extern void draw_game_over(void);
extern void draw_survival_result(void);
extern void draw_fighter_names(void);
extern void draw_round_timer(void);
extern void draw_energy_bars(void);
extern void draw_total_time(void);
extern void draw_round_marks(void);
extern void draw_stage_number(void);
extern void draw_survival_round(void);
extern void draw_survival_line(void);
extern void draw_streak_line(void);
extern void draw_join_line(void);
extern void draw_super_ko_signs(void);
extern void draw_body_figures(void);
extern void draw_winner(void);
extern void draw_judgement(void);
extern void draw_replay(void);
extern void draw_match_title(void);
extern void draw_round_number(void);
extern void draw_shake_stick(unsigned char);
extern void erase_shake_stick(unsigned char);

void game_disp_step(void);
void game_disp_warning_int(void);
void game_disp_warning(void);
void game_disp_adv_int(void);
void game_disp_adv(void);
void game_disp_sel_int(void);
void game_disp_sel(void);
void game_disp_game_int(void);
void game_disp_game(void);
void game_disp_continue_int(void);
void game_disp_continue(void);
void game_disp_intrude_int(void);
void game_disp_intrude(void);
void game_disp_ending_int(void);
void game_disp_ending(void);
void game_disp_name_int(void);
void game_disp_name(void);
void game_disp_ranking_int(void);
void game_disp_ranking(void);
void game_disp_over_int(void);
void game_disp_over(void);
void game_disp_test_int(void);
void game_disp_test(void);
void game_disp_result_int(void);
void game_disp_result(void);
void draw_fight_status(void);

/* Names of the state and times of the frame

   main_mode_name and sub_mode_name are the name of the game's state and of the step it is
   in, which the debug screen shows. The rest are the readings of the clock from which the
   load of the processor is worked out. */

unsigned char viper_rank_drawn = 0;

/* First call of the task "game_disp", which puts the two-dimensional pictures of the screen
   together. */
void game_disp(void)
{
    cur->routine = game_disp_step;
}

/* Calls the routine for the main mode. */
void game_disp_step(void)
{
    Fn tbl[24] = {
        game_disp_warning_int, game_disp_warning, game_disp_adv_int, game_disp_adv,
        game_disp_sel_int, game_disp_sel, game_disp_game_int, game_disp_game,
        game_disp_continue_int, game_disp_continue, game_disp_intrude_int, game_disp_intrude,
        game_disp_ending_int, game_disp_ending, game_disp_name_int, game_disp_name,
        game_disp_ranking_int, game_disp_ranking, game_disp_over_int, game_disp_over,
        game_disp_test_int, game_disp_test, game_disp_result_int, game_disp_result
    };

    if (!(debug_switches & 0x4000000) && !(game_para_disp & 0x8000))
        tbl[main_mode]();
}

/* Main mode WARNING_INT: no status display. */
void game_disp_warning_int(void)
{
    game_para_disp = 0x2000;
}

/* Main mode WARNING_DSP: the warning that the game is for Japan only. */
void game_disp_warning(void)
{
    if (country == 0) {
        draw_text("          W  A  R  N  I  N  G", text_layer, 0xA, 0xA, 0, 0);
        draw_text("THIS GAME IS TO BE USED ONLY IN JAPAN.", text_layer, 0xA, 0xE, 0, 0);
        draw_text("EXPORT,SALES,DISTRIBUTION AND/OR", text_layer, 0xA, 0x11, 0, 0);
        draw_text("OPERATION OUTSIDE THIS AREA MAY", text_layer, 0xA, 0x14, 0, 0);
        draw_text("CONSTITUTE A VIOLATION OF INTERNATIONAL", text_layer, 0xA, 0x17, 0, 0);
        draw_text("LAWS ON COPYRIGHTS AND/OR INDUSTRIAL", text_layer, 0xA, 0x1A, 0, 0);
        draw_text("PROPERTY RIGHTS AND SUBJECT THE", text_layer, 0xA, 0x1D, 0, 0);
        draw_text("VIOLATING PARTY TO LEGAL PROCEEDINGS.", text_layer, 0xA, 0x20, 0, 0);
        draw_text("SEGA ENTERPRISES,LTD.", text_layer, 0xA, 0x23, 0, 0);
    }
}

/* Main mode ADV_INT. */
void game_disp_adv_int(void)
{
    tile_colors_requested = 1;
    clear_layers_0_2();
    game_para_disp = 0x2000;
    load_adv_tiles();
    tilemap_set_tile_0_empty();
}

/* Main mode ADV_DSP: what the parts of the attract mode put on the screen. */
void game_disp_adv(void)
{
    switch (sub_mode) {
    case 0:
        clear_layers_0_2();
        break;
    case 2:
        clear_layers_0_2();
        draw_sega_logo();
        billboard_request = 4;
        break;
    case 4:
        clear_text_layer();
        layer_priority = 0xF00;
        draw_title();
        break;
    case 6:
        draw_advisory();
        break;
    case 9:
        sko_glow_step = 0;
        clear_layers_0_2();
        clear_layer_2_copy();
        adv_next_page();
        break;
    case 10:
        adv_draw_page();
    case 3:
    case 5:
    case 11:
        draw_adv_credits();
        break;
    }
}

/* Main mode SEL_INT. */
void game_disp_sel_int(void)
{
    tile_colors_requested = 1;
    clear_layers_0_2();
    game_para_disp |= 0x2000;
    load_select_tiles();
    viper_rank_drawn = 0;
    layer_priority = 0x300;
}

/* Main mode SEL_DSP: the choice of a fighter. */
void game_disp_sel(void)
{
    draw_select_names();
    if ((sub_mode_mask & 0x40000000) && survival_mode == 0)
        draw_select_credits();
}

/* Main mode GAME_INT. */
void game_disp_game_int(void)
{
    tile_colors_requested = 1;
    fight_tiles_requested = 1;
    game_para_disp = 0;
    layer_priority = 0xF00;
    tilemap_set_tile_0_filled();
    billboard_request = 2;
    rank_glow_step = 0;
    viper_rank_drawn = 0;
}

/* Main mode GAME_DSP: sets by the sub mode what is shown during a fight. */
void game_disp_game(void)
{
    if (camera_ptr->cam_mode == 3)
        game_para_disp |= 0x4000;
    else
        game_para_disp &= ~0x4000;
    switch (sub_mode) {
    case 0:
    case 1:
        billboard_request = 7;
        tile_colors_requested = 1;
        game_para_disp |= 0x2000;
        return;
    case 6:
        sko_glow_step = 0;
    case 4:
        billboard_request = 7;
        tile_colors_requested = 1;
        return;
    case 8:
        clear_layers_0_2();
        clear_layer_2_copy();
        game_para_disp &= ~0x2000;
        game_para_disp |= 0x400;
        break;
    case 9:
        clear_layers_0_2();
        game_para_disp = 0x41F;
        break;
    case 11:
        clear_text_layer();
        game_para_disp |= 0x20;
        game_para_disp &= ~0x400;
        break;
    case 13:
        clear_text_layer();
        if (round_end == 3) {
            billboard_request = 5;
            game_para_disp = 0;
        } else {
            billboard_request = 3;
            game_para_disp |= 0x100;
        }
        return;
    case 15:
        clear_text_layer();
        game_para_disp = 0x200;
        return;
    case 17:
        clear_text_layer();
        game_para_disp = 0x80;
        billboard_request = 8;
        return;
    case 19:
        clear_text_layer();
        game_para_disp &= ~0x280;
        game_para_disp |= 0x2000;
        return;
    }
    draw_fight_status();
}

/* Main mode CONTINUE_INT. */
void game_disp_continue_int(void)
{
    tile_colors_requested = 1;
    over_colors_loaded = 0;
    clear_layers_0_2();
    load_continue_tiles();
    game_para_disp |= 0x2000;
}

/* Main mode CONTINUE_DSP. */
void game_disp_continue(void)
{
    draw_continue();
    if (viper_rank_drawn == 0) {
        draw_viper_rank();
        viper_rank_drawn = 1;
    }
}

/* Main mode INTRUDE_INT. */
void game_disp_intrude_int(void)
{
    clear_layers_0_2();
    billboard_request = 7;
    game_para_disp |= 0x2000;
}

/* Main mode INTRUDE_DSP. */
void game_disp_intrude(void)
{
    draw_challenger_comes();
}

/* Main mode ENDING_INT. */
void game_disp_ending_int(void)
{
    game_para_disp |= 0x2000;
}

/* Main mode ENDING_DSP: nothing. */
void game_disp_ending(void)
{
}

/* Main mode NAME_INT. */
void game_disp_name_int(void)
{
    tile_colors_requested = 1;
    name_colors_loaded = 0;
    clear_layers_0_2();
    load_name_tiles();
}

/* Main mode NAME_DSP: nothing. */
void game_disp_name(void)
{
}

/* Main mode RANKING_INT: nothing. */
void game_disp_ranking_int(void)
{
}

/* Main mode RANKING_DSP: nothing. */
void game_disp_ranking(void)
{
}

/* Main mode OVER_INT. */
void game_disp_over_int(void)
{
    tile_colors_requested = 1;
    over_colors_loaded = 0;
    clear_layers_0_2();
    load_over_tiles();
    billboard_request = 7;
    game_para_disp |= 0x2000;
}

/* Main mode OVER_DSP. */
void game_disp_over(void)
{
    draw_game_over();
    draw_viper_rank();
}

/* Main mode TEST_INT. */
void game_disp_test_int(void)
{
    clear_layers_0_2();
    game_para_disp |= 0x2000;
}

/* Main mode TEST_DSP: nothing. */
void game_disp_test(void)
{
}

/* Main mode RESULT_INT. */
void game_disp_result_int(void)
{
    tile_colors_requested = 1;
    clear_layers_0_2();
    load_over_tiles();
    billboard_request = 7;
    game_para_disp |= 0x2000;
}

/* Main mode RESULT_DSP. */
void game_disp_result(void)
{
    draw_survival_result();
}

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
