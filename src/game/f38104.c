/* FUNC 0x38104 0x70 */
/* RODATA 0xA0F80 */
/* SYM memcpy 0x1E18 */
typedef void (*Fn)(void);
extern void game_disp_warning_int(void);
extern void game_disp_warning(void);
extern void game_disp_adv_int(void);
extern void game_disp_adv(void);
extern void game_disp_sel_int(void);
extern void game_disp_sel(void);
extern void game_disp_game_int(void);
extern void game_disp_game(void);
extern void game_disp_continue_int(void);
extern void game_disp_continue(void);
extern void game_disp_intrude_int(void);
extern void game_disp_intrude(void);
extern void game_disp_ending_int(void);
extern void game_disp_ending(void);
extern void game_disp_name_int(void);
extern void game_disp_name(void);
extern void game_disp_ranking_int(void);
extern void game_disp_ranking(void);
extern void game_disp_over_int(void);
extern void game_disp_over(void);
extern void game_disp_test_int(void);
extern void game_disp_test(void);
extern void game_disp_result_int(void);
extern void game_disp_result(void);
extern unsigned int D_591D14, D_58FD5C;
extern unsigned char D_58FD98;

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

    if (!(D_591D14 & 0x4000000) && !(D_58FD5C & 0x8000))
        tbl[D_58FD98]();
}
