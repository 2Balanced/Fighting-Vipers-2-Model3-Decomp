/* FUNC 0x44BD4 0x868 */
/* RODATA 0xA1650 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Coli *D_75124;
extern Player *D_7511C, *D_75120;
extern int D_591D14, D_274964;
extern char *D_274990;
extern char D_30E00C[], D_30E010[], D_30E014[], D_30E018[], D_30E01C[], D_30E020[], D_30E024[], D_30E028[], D_30E02C[], D_30E030[], D_30E034[], D_30E038[], D_30E03C[], D_30E040[], D_30E044[];
extern const unsigned int D_7AB14[];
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
    if (!(D_591D14 & 0x4000000)) {
        cur = D_75124;
        g = D_7511C;
        g2 = D_75120;
        stopwatch0_start();
        cur->nosink = 0;
        cur->ra_calc = 0;
        cur->old_coli_count = cur->wall_break = 0;
        cur->touch_timer = 0;
        cur->nage_timer = 0;
        cur->attack_timer = 0;
        cur->dir_calc = D_274990;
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
        D_274964 = 0;
        coli_set_direction();
        cur->dir_ox = cur->dir_gx;
        cur->dir_oz = cur->dir_gz;
        fill_word_block(g->points1, 0x240, 0);
        fill_word_block(g2->points1, 0x240, 0);
        cur->routine = coli_step;
        stopwatch0_read(D_30E00C);
        stopwatch0_start();
    }
}

/* One frame of the collisions: the fighters' bodies, the walls, the hits. */
void coli_step(void)
{
    float zero = 0;

    stopwatch0_start();
    if (D_591D14 & 0x4000000)
        return;
    g = D_7511C;
    g2 = D_75120;
    cur = D_75124;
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
        g->attk_mask = D_7AB14[g->attk_unit];
    else
        g->attk_mask = 0;
    if ((g2->mot_kind & 0x800000) && g2->mot_coma >= g2->motd_main)
        g2->attk_mask = D_7AB14[g2->attk_unit];
    else
        g2->attk_mask = 0;
    player_part_factors(g);
    player_part_factors(g2);
    player_part_radii(g);
    player_part_radii(g2);
    stopwatch0_read(D_30E010);
    stopwatch0_start();
    coli_sidestep();
    stopwatch0_read(D_30E014);
    stopwatch0_start();
    coli_push_sideways();
    stopwatch0_read(D_30E018);
    stopwatch0_start();
    coli_set_direction();
    stopwatch0_read(D_30E01C);
    stopwatch0_start();
    coli_set_dir_diff();
    stopwatch0_read(D_30E020);
    stopwatch0_start();
    coli_next_tables();
    stopwatch0_read(D_30E024);
    stopwatch0_start();
    coli_bodies();
    stopwatch0_read(D_30E028);
    stopwatch0_start();
    coli_heights();
    stopwatch0_read(D_30E02C);
    stopwatch0_start();
    coli_walls();
    stopwatch0_read(D_30E030);
    stopwatch0_start();
    coli_push_from_walls();
    stopwatch0_read(D_30E034);
    stopwatch0_start();
    coli_move_matrices();
    stopwatch0_read(D_30E038);
    stopwatch0_start();
    coli_hits();
    stopwatch0_read(D_30E03C);
    stopwatch0_start();
    player_meet_obstacles(D_7511C);
    stopwatch0_read(D_30E040);
    stopwatch0_start();
    player_meet_obstacles(D_75120);
    stopwatch0_read(D_30E044);
    stopwatch0_start();
}
