/* FUNC 0x38BB8 0x66C */
/* RODATA 0xA111C */

/* The main loop and the tasks */

#include "book.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");
register char *sp asm("r1");

extern Settings bookkeep_assignment;
extern Bookkeeping bookkeep;
extern Player *player0_ptr, *player1_ptr, *winner_player, *loser_player;
extern unsigned char irq_mask, board_switches, survival_stage_no, cpu_match_over, game_main_written_only_1;
extern unsigned char game_main_written_only_2;
extern unsigned char game_main_written_only_3, game_main_written_only_4, game_main_written_only_5, main_mode;
extern unsigned char mode_request, stage_no, loaded_stage_no;
extern unsigned char entry_players, switches_unlocked, board_switches_on, board_switches_off;
extern unsigned char switches_toggled, sub_mode;
extern short sound_test_no;
extern int model_count, nodes_offset_set, game_frame_1p, game_frame_vs, adv_frame, svv_frame, cpu_difficulty;
extern int rounds_to_win, spare_damage, stage_draw_flags, mtx_stack_end[], pmg_stack_end[];
extern int stage_records[], CROM_MODEL_POLYGONS[], CROM_MODEL_FILES[], check_timer0[], check_timer1[];
extern int check_timer2[], *cur_stage, *pmg_stack_top, *model_poly_counts, irq_frame_hook;
extern int irq_tile_04_hook, irq_tile_08_hook, task_count, running_task_no, debug_switches, frame_count;
extern int game_flags, main_mode_mask, *mtx_stack_top;
extern float fog_scroll_atten, fog_scroll_density, stage_gravity, stage_x, stage_h, cage_height, coma_step;
extern char CROM_REAL3D_DATA[];
extern unsigned int frame_start;
extern volatile unsigned char SYS_LED;
extern Task *entry1_ptr[], *running_task;
extern TaskSetup task_setups[];

extern void irq_on(void);
extern void read_switches(void);
extern void bookkeep_load_all(void);
extern void bookkeep_empty(void);
extern void clock_init(void);
extern void security_start_check(void);
extern void sound_reset(void);
extern void event_max_init(void);
extern void texture_queues_init(void);
extern void tilemap_init(void);
extern void windows_init(void);
extern void real3d_init(void);
extern void measure_frame(void);
extern void pmg_init(void);
extern void real3d_loading_off(void);
extern void rand_seed(void);
extern void players_init(void);
extern void player_set_armor_values(void);
extern void keys_set_fighters(void);
extern void keys_set_objects(void);
extern void skeletons_set_tables(void);
extern void coin_init(void);
extern void ramobj_reset(void);
extern void camera_load_defaults(void);
extern void end_frame(void);
extern void demo_init(void);
extern void random_stages_reset(void);
extern void check_move_frames(void);
extern void billboard_step(void);
extern void texture_load(int, int, int, int);
extern void real3d_start(char *);
extern void database_add(char *, int);
extern void crom_bank(int);
extern void random_fighters_reset(unsigned char);
extern void fill_word_block(int *, int, int);
extern int billboard_init(void);
extern void game_frame_empty(void);
extern void read_inputs(void);
extern void update_debug_switches(void);
extern void check_test_button(void);
extern void start_buttons_step(void);
extern void save_regs(void);
extern void main_state_step(void);
extern void restore_regs(void);
extern void pmg_begin_frame(void);
extern void load_colors(void);
extern void windows_step(void);
extern void texture_loader_run(void);
extern void pmg_end_frame(void);
extern void stopwatch3_start(void);
extern void stopwatch3_read(void *);
extern void mtx_push(void);
extern void tasks_update_times(void);

void clear_irq_hooks(void);
void tasks_init(void);
void game_main_empty(void);
void game_frame(void);
void tasks_run(void);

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
    nodes_offset_set = 0;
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
    game_main_empty();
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
    game_main_written_only_1 = 0;
    game_main_written_only_2 = 0;
    game_main_written_only_3 = 0;
    game_main_written_only_4 = 0;
    sound_test_no = 0;
    game_main_written_only_5 = 0;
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

/* One frame: the inputs, the main state, the tasks, the debug windows and the display list. */
void game_frame(void)
{
    unsigned int t;

    asm volatile ("mftb %0" : "=r" (t));
    frame_start = t;
    SYS_LED = -frame_count++;
    game_frame_empty();
    read_inputs();
    if (switches_unlocked != 1) {
        switches_toggled = 0;
        board_switches_off = 0;
        board_switches_on = 0;
        board_switches = 0;
        debug_switches = 0;
    }
    update_debug_switches();
    check_test_button();
    start_buttons_step();
    if ((main_mode_mask & 0xC00) && sub_mode < 0x20) {
        save_regs();
        main_state_step();
        restore_regs();
    } else {
        pmg_begin_frame();
        save_regs();
        main_state_step();
        restore_regs();
        tasks_run();
        load_colors();
        windows_step();
        texture_loader_run();
        pmg_end_frame();
    }
}

/* The interrupts of the tile generator call nothing more: clears their hooks. Nothing sets one later. */
void clear_irq_hooks(void)
{
    int zero = 0;

    irq_frame_hook = zero;
    irq_tile_04_hook = zero;
    irq_tile_08_hook = zero;
}

/* Puts the routine, the flag and the number from the task list task_setups into every task's
   record. */
void tasks_init(void)
{
    Task **pp = entry1_ptr;
    TaskSetup *s = task_setups;
    int i, n = task_count;
    int zero = 0;

    for (i = 0; i < n; i++, s++, pp++) {
        cur = *pp;
        cur->flag = s->flag;
        cur->routine = (int)s->routine;
        cur->no = s->no;
        cur->time = zero;
        cur->longest = zero;
        cur->average = zero;
        cur->total = zero;
        cur->runs = zero;
    }
}

/* Runs the tasks one after the other and measures their times. If the copyright text was wrong
   (security_start_check), it also pushes a matrix that nothing takes off again, during half of the
   time: the copy protection. */
void tasks_run(void)
{
    int i, n;
    Task **pp;
    int s;

    n = task_count;
    pp = entry1_ptr;
    for (i = 0; i < n; i++, pp++) {
        stopwatch3_start();
        cur = *pp;
        asm ("mr %0,1" : "=r" (s));    /* the stack pointer, kept by the task */
        cur->stack = s;
        running_task = cur;
        running_task_no = i;
        cur->matrix_stack = mtx_stack_top;
        if (cur->flag & 1)
            cur->routine();
        stopwatch3_read(((char *)&cur->time));
    }
    if ((game_flags & 1) && (frame_count & 0x800))
        mtx_push();
    tasks_update_times();
}

/* First call of the task "trash": nothing. */
void trash(void)
{
}

/* Nothing. game_main calls it once while it sets the game up, after clearing the fog's scroll. */
void game_main_empty(void)
{
}

/* Nothing, and nothing calls it or points to it. It lies after game_main_empty, which game_main
   calls, and before empty_after_game_main_empty_2, at the end of the file. */
void empty_after_game_main_empty(void)
{
}

/* Nothing, and nothing calls it or points to it. The last function of the file, after
   empty_after_game_main_empty; windows_init of window.c follows. */
void empty_after_game_main_empty_2(void)
{
}
