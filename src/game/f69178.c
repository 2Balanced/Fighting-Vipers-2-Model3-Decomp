/* FUNC 0x69178 0x208 */
#include "cloth.h"
#include "player.h"

register Player *g asm("r14");
extern unsigned char round_end;
extern RamObject mirror_objects[];
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern float ground_height(float, float);
extern void mtx_move_y(float);
extern void mtx_mul(void *);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_node_matrix();
extern void pmg_draw_model(int);

/* Draws the pieces, or with n = 1 their shadows. */
void armor_draw_pieces(signed char n)
{
    ArmorPiece *p;
    signed char cnt;
    short id;

    if (round_end == 3 && n != 0)
        return;
    p = g->pieces;
    if (g->armor_flag & 4) {
        cnt = 14;
    } else if (g->armor_flag & 8) {
        cnt = 10;
        p += 14;
    } else
        return;
    mtx_push();
    while ((unsigned int)cnt-- > 0) {
        if (!((int)p->flag & 1)) {
            p++;
            continue;
        }
        if ((int)p->flag & 2) {
            if (n == 1 || ((int)p->flag & 4) || round_end == 3) {
                p++;
                continue;
            }
        }
        mtx_identity();
        if (n == 0) {
            id = p->model;
        } else {
            mtx_move_y(ground_height(p->pos.x, p->pos.z));
            mtx_mul(g->shadow_mtx);
            id = p->shadow;
        }
        if (g->chara == 4 && (((int)p->flag >> 11) & 1) && n == 0) {
            mtx_mul(mirror_objects[g->no].mtx);
            model_set_texture_offset(0, g->no * 8, 0);
            pmg_draw_node_matrix(&mirror_objects[g->no]);
        } else {
            mtx_mul(p);
            model_set_texture_offset(0, g->no * 8, 0);
            pmg_draw_model(id);
        }
        p++;
    }
    mtx_pop();
}
