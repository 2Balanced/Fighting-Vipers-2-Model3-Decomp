/* FUNC 0x57264 0xAC */
#include "cloth.h"
#include "player.h"
#include "trail.h"

extern void view_set_priority();
extern void pmg_draw_node_matrix();
extern void pmg_new_node(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_pop(void);

extern Trail trail_records[][11];
extern RamObject trail_objects[][11];

/* Draws the trails of one fighter. */
void player_draw_trails(Player *p)
{
    int idx = p->no;
    int i;

    view_set_priority(2);
    pmg_new_node();
    mtx_push();
    mtx_identity();
    for (i = 0; i < 11; i++)
        if (trail_records[idx][i].on)
            pmg_draw_node_matrix(&trail_objects[idx][i]);
    mtx_pop();
}
