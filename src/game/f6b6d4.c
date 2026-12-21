/* FUNC 0x6B6D4 0x2B4 */
/* RODATA 0xB25E0 */
#include "player.h"
#include "stage.h"

register Player *g asm("r14");

extern float scratch_mtx[];
extern Stage *cur_stage;
extern void mtx_load(float *);
extern void mtx_store(float *);
extern void mtx_mul(void *);
extern void mtx_translate(float, float, float);
extern void mtx_turn_z(unsigned short), mtx_turn_y(unsigned short), mtx_turn_x(unsigned short);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(int);
extern void mtx_get_pos(Vec3 *);
extern float ground_height(float, float);

/* Draws one of the models a fighter wears or holds, and its shadow. */
void draw_worn(PartModel *a, PartModel *b)
{
    Vec3 v;
    int n;

    if (g->weapon_flag & 1) {
        if (b->hand == 1)
            mtx_load(g->weapon_mtx1);
        else
            mtx_load(g->weapon_mtx2);
        if (b->on_first != 0)
            mtx_translate(b->x, b->y, b->z);
        if (g->chara == 7 && (g->flag & 0x2000000))
            mtx_translate(0.0f, 0.0f, 0.22f);
        mtx_turn_z(b->held_zang);
        mtx_turn_y(b->held_yang);
        mtx_turn_x(b->held_xang);
        mtx_store(scratch_mtx);
        model_set_texture_offset(0, g->no * 8, -1);
        if (g->weapon_flag & 0x20)
            pmg_draw_model(b->moving);
        else
            pmg_draw_model(b->held);
        if (cur_stage->shadows != 0) {
            mtx_load(g->shadow_mtx[0]);
            mtx_mul(scratch_mtx);
            mtx_get_pos(&v);
            if (ground_height(v.x, v.z) < 0.0 || g->beside_ring != 0) {
                mtx_load(g->shadow_mtx[1]);
                mtx_mul(scratch_mtx);
            }
            if (g->weapon_flag & 0x20)
                n = b->moving_shadow;
            else
                n = b->held_shadow;
            if (n > 0)
                pmg_draw_model(n);
        }
    } else if (b->bone >= 0) {
        float (*m)[12] = g->mtx[0];

        mtx_load(m[b->bone]);
        if (b->on_first != 0) {
            mtx_translate(a->x, a->y, a->z);
            mtx_turn_z(a->zang);
            mtx_turn_y(a->yang);
            mtx_turn_x(a->xang);
        }
        mtx_translate(b->x, b->y, b->z);
        mtx_turn_z(b->zang);
        mtx_turn_y(b->yang);
        mtx_turn_x(b->xang);
        mtx_store(scratch_mtx);
        model_set_texture_offset(0, g->no * 8, -1);
        pmg_draw_model(b->worn);
        if (cur_stage->shadows != 0) {
            mtx_load(g->shadow_mtx[0]);
            mtx_mul(scratch_mtx);
            mtx_get_pos(&v);
            if (ground_height(v.x, v.z) < 0.0 || g->beside_ring != 0) {
                mtx_load(g->shadow_mtx[1]);
                mtx_mul(scratch_mtx);
            }
            n = b->worn_shadow;
            if (n > 0)
                pmg_draw_model(n);
        }
    }
}
