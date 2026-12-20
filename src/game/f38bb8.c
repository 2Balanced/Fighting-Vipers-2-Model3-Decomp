/* FUNC 0x38BB8 0x3EC */
/* RODATA 0xA111C */
#include "book.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Settings D_120520;
extern Bookkeeping D_11F024;
extern Player *D_7511C, *D_75120, *D_581508, *D_58150C;
extern unsigned char D_580E30, D_580F00, D_581460, D_5814AB, D_581694, D_581695, D_581696, D_581697, D_5816BC, D_58FD98, D_58FD9A, D_58FD9F, D_58FDA0, D_58FDAA;
extern short D_5814D6;
extern int D_580C78, D_580C80, D_580E28, D_5813F0, D_581418, D_58141C, D_581420, D_581424, D_581428, D_58142C, D_58143C, D_5814B4, D_58FD4C, D_591D14;
extern float D_581138, D_58113C, D_5813E8, D_5813F8, D_5813FC, D_581400, D_5817F4;
extern int D_5900C8[], D_591D10[], D_8D11C[], D_FFDC5004[], D_FFF10000[];
extern char D_FFDF9800[];
extern int D_30E00C[], D_30E04C[], D_30E08C[];
extern int *D_58FD90, *D_58FDC4, *D_5900CC, *D_580E90;
extern void clear_play_counts(void), irq_on(void), read_switches(void), bookkeep_load_all(void),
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

    D_580E30 = 0x6E;
    D_5813F0 = 0;
    D_58FDC4 = D_5900C8;
    D_5900CC = D_591D10;
    clear_play_counts();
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
    real3d_start(D_FFDF9800);
    p = D_FFF10000;
    while (*++p != -1)
        database_add((char *)D_FFF10000 + *p, D_580C78);
    D_580E90 = D_FFDC5004;
    measure_frame();
    pmg_init();
    real3d_loading_off();
    rand_seed();
    D_581138 = 0;
    D_58113C = 0;
    F_39218();
    D_591D14 = 0;
    D_5813E8 = 0.0040833335f;
    players_init();
    D_581508 = g;
    D_58150C = g2;
    g->chara = 1;
    g2->chara = 3;
    g->energy_max = D_120520.energy_vs;
    g2->energy_max = D_120520.energy_vs;
    D_58142C = D_120520.matches_1p;
    D_581428 = D_120520.difficulty;
    D_58143C = D_11F024.spare_damage;
    D_580E28 = D_11F024.first_frame;
    D_581418 = D_120520.round_time_1p << 6;
    D_58141C = D_120520.round_time_vs << 6;
    D_581420 = D_120520.adv_time << 6;
    D_581424 = D_120520.svv_time << 6;
    g->armor_flag = 0;
    g2->armor_flag = 0;
    player_set_armor_values();
    g = g2;
    player_set_armor_values();
    g = D_7511C;
    g2 = D_75120;
    keys_set_fighters();
    keys_set_objects();
    skeletons_set_tables();
    D_581694 = 0;
    D_581695 = 0;
    D_581696 = 0;
    D_581697 = 0;
    D_5814D6 = 0;
    D_5816BC = 0;
    D_58FDAA = 0;
    D_5814AB = 0;
    D_58FD9A = 0;
    D_58FD98 = 0;
    D_58FD4C = 0x80000000;
    D_5817F4 = 1.0f;
    coin_init();
    D_58FDA0 = 0xFF;
    D_58FD9F = 1;
    D_58FD90 = D_8D11C;
    D_5813FC = 0;
    D_5814B4 = 0;
    D_581460 = 6;
    D_5813F8 = 5.0f;
    D_581400 = 2.7f;
    if (D_120520.survival != 0)
        D_5813F0 |= 4;
    ramobj_reset();
    crom_bank(3);
    camera_load_defaults();
    end_frame();
    demo_init();
    random_fighters_reset(0);
    random_stages_reset();
    billboard_init();
    fill_word_block(D_30E00C, 0x10, 0);
    fill_word_block(D_30E04C, 0x10, 0);
    fill_word_block(D_30E08C, 0x10, 0);
    g = D_7511C;
    g2 = D_75120;
    if (D_580F00 & 4)
        check_move_frames();
    for (;;) {
        game_frame();
        billboard_step();
        end_frame();
    }
}
