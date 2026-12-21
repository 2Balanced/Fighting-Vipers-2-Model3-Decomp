/* FUNC 0x58E14 0x4A4 */
#include "cloth.h"
#include "player.h"
#include "task.h"

register Player *g asm("r14");

extern RamObject cloth_objects[2][16];
extern Task *cloth0_ptr;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_load(float *);
extern void draw_cloth_shapes(Player *);
extern void pmg_draw_node_matrix(), model_set_texture_offset();

/* Draws the cloth of a fighter. */
void player_draw_cloth(void)
{
    signed char no;
    int i;

    mtx_push();
    mtx_identity();
    no = g->no;
    switch (g->chara) {
    case 1:
        if (cloth_objects[no][0].size != 0) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][1]);
        }
        break;
    case 2:
        if (cloth_objects[no][0].size != 0) {
            for (i = 0; i < 3; i++) {
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][i]);
            }
        }
        break;
    case 11:
        if (cloth_objects[no][0].size != 0) {
            for (i = 1; i < 3; i++) {
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][i]);
            }
        }
        if (!(g->armor_flag & 4)) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            mtx_load(g->mtx[0][10]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][3]);
            mtx_load(g->mtx[0][6]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][4]);
            mtx_load(g->mtx[0][11]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][5]);
            mtx_load(g->mtx[0][7]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][6]);
        }
        if (!(g->armor_flag & 8)) {
            mtx_load(g->mtx[0][21]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][7]);
            mtx_load(g->mtx[0][16]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][8]);
        }
        break;
    case 3:
        if (cloth_objects[no][0].size != 0) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][1]);
        }
        break;
    case 0:
        if (g->armor_flag & 4) {
            if (cloth_objects[no][0].size != 0)
                model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
        }
        break;
    case 6:
        if (cloth_objects[no][0].size != 0) {
            model_set_texture_offset(-1, no * 8, -1);
            pmg_draw_node_matrix(&cloth_objects[no][0]);
            if (!(g->armor_flag & 8)) {
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][1]);
            }
        }
        break;
    case 4:
        if (!(g->armor_flag & 4)) {
            for (i = 0; i < 2; i++) {
                mtx_load(cloth_objects[no][i].mtx);
                model_set_texture_offset(-1, no * 8, -1);
                pmg_draw_node_matrix(&cloth_objects[no][i]);
            }
        }
        break;
    }
    if (cloth0_ptr->flag & 0x40000000)
        draw_cloth_shapes(g);
    mtx_pop();
}
