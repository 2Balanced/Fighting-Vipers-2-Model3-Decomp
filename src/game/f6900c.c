/* FUNC 0x6900C 0xE4 */
#include "player.h"

register Player *g asm("r14");

extern char D_4730A0[];
extern char D_473048[];

extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void mtx_rot_z_back(int);
extern void mtx_store(void *);
extern int ramobj_add();
extern void mtx_pop(void);

/* Works out the matrix of a piece. */
void armor_piece_matrix(ArmorPiece *p)
{
    mtx_push();
    mtx_identity();
    mtx_translate(p->pos.x, p->pos.y, p->pos.z);
    if (g->chara >= 12 && g->chara <= 13) {
        mtx_rot_y_back((unsigned short)p->yang);
        mtx_rot_x_back((unsigned short)p->xang);
        mtx_rot_z_back((unsigned short)p->zang);
    } else {
        mtx_rot_z_back((unsigned short)p->zang);
        mtx_rot_y_back((unsigned short)p->yang);
        mtx_rot_x_back((unsigned short)p->xang);
    }
    mtx_store(p);
    if (g->chara == 4 && (p->flag & 0x800)) {
        mtx_store(&D_4730A0[g->no * 0xA0]);
        ramobj_add(&D_473048[g->no * 0xA0]);
    }
    mtx_pop();
}
