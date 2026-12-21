/* FUNC 0x44BD4 0x868 */
/* RODATA 0xA1650 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Coli *coli_ptr;
extern Player *player0_ptr, *player1_ptr;
extern int debug_switches, remain_ctr;
extern char *dir_none;
extern int check_timer0[];
extern const unsigned int attk_unit_balls[];
extern void stopwatch0_start(void), coli_set_direction(void), coli_step(void);
extern void vec_clear(float *), player_part_factors(Player *), player_part_radii(Player *),
    player_meet_obstacles(Player *);
extern void coli_sidestep(void), coli_push_sideways(void), coli_set_dir_diff(void), coli_next_tables(void),
    coli_bodies(void), coli_heights(void), coli_walls(void), coli_push_from_walls(void),
    coli_move_matrices(void), coli_hits(void);
extern void fill_word_block(void *, int, int);
extern int stopwatch0_read();

/* First call of the task "coli", the collisions: clears what is kept from frame to frame. */
void coli(void)
{
    if (!(debug_switches & 0x4000000)) {
        cur = coli_ptr;
        g = player0_ptr;
        g2 = player1_ptr;
        stopwatch0_start();
        cur->nosink = 0;
        cur->ra_calc = 0;
        cur->old_coli_count = cur->wall_break = 0;
        cur->touch_timer = 0;
        cur->nage_timer = 0;
        cur->attack_timer = 0;
        cur->dir_calc = dir_none;
        cur->wall_x = 0;
        cur->wall_z = 0;
        g->wall_stop = 0;
        g2->wall_stop = 0;
        g->touch_org = 0;
        g->touch = 0;
        g->slip = 0;
        g->near = 0;
        g->near2 = 0;
        g->behind_w = 0;
        g2->touch_org = 0;
        g2->touch = 0;
        g2->slip = 0;
        g2->near = 0;
        g2->near2 = 0;
        g2->behind_w = 0;
        g->y_max = g->y_min = 0;
        g2->y_max = g2->y_min = 0;
        remain_ctr = 0;
        coli_set_direction();
        cur->dir_ox = cur->dir_gx;
        cur->dir_oz = cur->dir_gz;
        fill_word_block(g->points1, 0x240, 0);
        fill_word_block(g2->points1, 0x240, 0);
        cur->routine = coli_step;
        stopwatch0_read(&check_timer0[0]);
        stopwatch0_start();
    }
}

/* One frame of the collisions: the fighters' bodies, the walls, the hits. */
void coli_step(void)
{
    float zero = 0;

    stopwatch0_start();
    if (debug_switches & 0x4000000)
        return;
    g = player0_ptr;
    g2 = player1_ptr;
    cur = coli_ptr;
    g->flag &= ~0x20000;
    g2->flag &= ~0x20000;
    g->old_touch = g->coli_touch;
    g2->old_touch = g2->coli_touch;
    cur->old_coli_count = cur->coli_count_r;
    if (cur->touch_timer > 0)
        cur->touch_timer--;
    if (cur->attack_timer > 0)
        cur->attack_timer--;
    if ((g->mot_kind | g2->mot_kind) & 0x800000)
        cur->attack_timer = 8;
    g->atk_res &= 0xE000;
    g2->atk_res &= 0xE000;
    vec_clear(((float *)&g->coli_move));
    vec_clear(((float *)&g->coli_wall));
    vec_clear(((float *)&g->coli_right));
    vec_clear(((float *)&g->coli_total));
    vec_clear(((float *)&g2->coli_move));
    vec_clear(((float *)&g2->coli_wall));
    vec_clear(((float *)&g2->coli_right));
    vec_clear(((float *)&g2->coli_total));
    g->coli_touch = zero;
    g->yara_mask = zero;
    g->walls_hit = zero;
    g->coli_under = zero;
    g->attk_mask = zero;
    g->no_coli = zero;
    g->hits = zero;
    g2->yara_mask = zero;
    g2->walls_hit = zero;
    g2->coli_touch = zero;
    g2->coli_under = zero;
    g2->attk_mask = zero;
    g2->no_coli = zero;
    cur->coli_sink_e = zero;
    cur->coli_sink_r = zero;
    cur->coli_count_e = zero;
    cur->coli_count_r = zero;
    cur->rob0_x = zero;
    cur->rob0_z = zero;
    cur->rob1_x = zero;
    cur->rob1_z = zero;
    if ((g->mot_kind & 0x800000) && g->mot_coma >= g->motd_main)
        g->attk_mask = attk_unit_balls[g->attk_unit];
    else
        g->attk_mask = 0;
    if ((g2->mot_kind & 0x800000) && g2->mot_coma >= g2->motd_main)
        g2->attk_mask = attk_unit_balls[g2->attk_unit];
    else
        g2->attk_mask = 0;
    player_part_factors(g);
    player_part_factors(g2);
    player_part_radii(g);
    player_part_radii(g2);
    stopwatch0_read(&check_timer0[1]);
    stopwatch0_start();
    coli_sidestep();
    stopwatch0_read(&check_timer0[2]);
    stopwatch0_start();
    coli_push_sideways();
    stopwatch0_read(&check_timer0[3]);
    stopwatch0_start();
    coli_set_direction();
    stopwatch0_read(&check_timer0[4]);
    stopwatch0_start();
    coli_set_dir_diff();
    stopwatch0_read(&check_timer0[5]);
    stopwatch0_start();
    coli_next_tables();
    stopwatch0_read(&check_timer0[6]);
    stopwatch0_start();
    coli_bodies();
    stopwatch0_read(&check_timer0[7]);
    stopwatch0_start();
    coli_heights();
    stopwatch0_read(&check_timer0[8]);
    stopwatch0_start();
    coli_walls();
    stopwatch0_read(&check_timer0[9]);
    stopwatch0_start();
    coli_push_from_walls();
    stopwatch0_read(&check_timer0[10]);
    stopwatch0_start();
    coli_move_matrices();
    stopwatch0_read(&check_timer0[11]);
    stopwatch0_start();
    coli_hits();
    stopwatch0_read(&check_timer0[12]);
    stopwatch0_start();
    player_meet_obstacles(player0_ptr);
    stopwatch0_read(&check_timer0[13]);
    stopwatch0_start();
    player_meet_obstacles(player1_ptr);
    stopwatch0_read(&check_timer0[14]);
    stopwatch0_start();
}
