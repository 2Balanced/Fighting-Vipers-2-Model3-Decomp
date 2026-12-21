/* FUNC 0x38BB8 0x3EC */
/* RODATA 0xA111C */
#include "book.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Settings bookkeep_assignment;
extern Bookkeeping bookkeep;
extern Player *player0_ptr, *player1_ptr, *winner_player, *loser_player;
extern unsigned char irq_mask, board_switches, survival_stage_no, cpu_match_over, D_581694, D_581695,
    D_581696, D_581697, D_5816BC, main_mode, mode_request, stage_no, loaded_stage_no, entry_players;
extern short sound_test_no;
extern int model_count, D_580C80, frame_count, game_flags, game_frame_1p, game_frame_vs, adv_frame, svv_frame,
    cpu_difficulty, rounds_to_win, spare_damage, stage_draw_flags, main_mode_mask, debug_switches;
extern float fog_scroll_atten, fog_scroll_density, stage_gravity, stage_x, stage_h, cage_height, coma_step;
extern int mtx_stack_end[], pmg_stack_end[], stage_records[], CROM_MODEL_POLYGONS[], CROM_MODEL_FILES[];
extern char CROM_REAL3D_DATA[];
extern int check_timer0[], check_timer1[], check_timer2[];
extern int *cur_stage, *mtx_stack_top, *pmg_stack_top, *model_poly_counts;
extern void clear_irq_hooks(void), irq_on(void), read_switches(void), bookkeep_load_all(void),
    bookkeep_empty(void), clock_init(void), security_start_check(void), sound_reset(void), tasks_init(void),
    event_max_init(void), texture_queues_init(void),
    tilemap_init(void), windows_init(void), real3d_init(void), measure_frame(void), pmg_init(void),
    real3d_loading_off(void), rand_seed(void), F_39218(void), players_init(void),
    player_set_armor_values(void), keys_set_fighters(void), keys_set_objects(void),
    skeletons_set_tables(void), coin_init(void), ramobj_reset(void), camera_load_defaults(void),
    end_frame(void), demo_init(void), random_stages_reset(void), check_move_frames(void), game_frame(void),
    billboard_step(void);
extern void texture_load(int, int, int, int), real3d_start(char *), database_add(char *, int), crom_bank(int),
    random_fighters_reset(unsigned char), fill_word_block(int *, int, int);
extern int billboard_init(void);

/* The program after the start: sets everything up, then runs the frames for ever. */
void game_main(void)
{
    int *p;

    irq_mask = 0x6E;
    game_flags = 0;
    mtx_stack_top = mtx_stack_end;
    pmg_stack_top = pmg_stack_end;
    clear_irq_hooks();
    irq_on();
    read_switches();
    bookkeep_load_all();
    bookkeep_empty();
    clock_init();
    security_start_check();
    sound_reset();
    tasks_init();
    event_max_init();
    texture_queues_init();
    texture_load(0x2E, 0, 0, -1);
    texture_load(0x35, 0, 0, -1);
    tilemap_init();
    windows_init();
    real3d_init();
    D_580C80 = 0;
    real3d_start(CROM_REAL3D_DATA);
    p = CROM_MODEL_FILES;
    while (*++p != -1)
        database_add((char *)CROM_MODEL_FILES + *p, model_count);
    model_poly_counts = CROM_MODEL_POLYGONS;
    measure_frame();
    pmg_init();
    real3d_loading_off();
    rand_seed();
    fog_scroll_atten = 0;
    fog_scroll_density = 0;
    F_39218();
    debug_switches = 0;
    stage_gravity = 0.0040833335f;
    players_init();
    winner_player = g;
    loser_player = g2;
    g->chara = 1;
    g2->chara = 3;
    g->energy_max = bookkeep_assignment.energy_vs;
    g2->energy_max = bookkeep_assignment.energy_vs;
    rounds_to_win = bookkeep_assignment.matches_1p;
    cpu_difficulty = bookkeep_assignment.difficulty;
    spare_damage = bookkeep.spare_damage;
    frame_count = bookkeep.first_frame;
    game_frame_1p = bookkeep_assignment.round_time_1p << 6;
    game_frame_vs = bookkeep_assignment.round_time_vs << 6;
    adv_frame = bookkeep_assignment.adv_time << 6;
    svv_frame = bookkeep_assignment.svv_time << 6;
    g->armor_flag = 0;
    g2->armor_flag = 0;
    player_set_armor_values();
    g = g2;
    player_set_armor_values();
    g = player0_ptr;
    g2 = player1_ptr;
    keys_set_fighters();
    keys_set_objects();
    skeletons_set_tables();
    D_581694 = 0;
    D_581695 = 0;
    D_581696 = 0;
    D_581697 = 0;
    sound_test_no = 0;
    D_5816BC = 0;
    entry_players = 0;
    cpu_match_over = 0;
    mode_request = 0;
    main_mode = 0;
    main_mode_mask = 0x80000000;
    coma_step = 1.0f;
    coin_init();
    loaded_stage_no = 0xFF;
    stage_no = 1;
    cur_stage = &stage_records[1];
    stage_h = 0;
    stage_draw_flags = 0;
    survival_stage_no = 6;
    stage_x = 5.0f;
    cage_height = 2.7f;
    if (bookkeep_assignment.survival != 0)
        game_flags |= 4;
    ramobj_reset();
    crom_bank(3);
    camera_load_defaults();
    end_frame();
    demo_init();
    random_fighters_reset(0);
    random_stages_reset();
    billboard_init();
    fill_word_block(check_timer0, 0x10, 0);
    fill_word_block(check_timer1, 0x10, 0);
    fill_word_block(check_timer2, 0x10, 0);
    g = player0_ptr;
    g2 = player1_ptr;
    if (board_switches & 4)
        check_move_frames();
    for (;;) {
        game_frame();
        billboard_step();
        end_frame();
    }
}
