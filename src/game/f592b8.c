/* FUNC 0x592B8 0xC8 */
#include "player.h"

extern void mtx_push(void);
extern void mtx_load(char *);
extern void mtx_store(char *);
extern void mtx_pop(void);
extern void ramobj_add();
extern char D_471C48[];
extern char D_471CA0[];
extern char D_471CE8[];

/* SANMAN's two pieces, which follow two bones. */
void player_draw_sanman_cloth(Player *o)
{
    int i = o->no * 0xA00;
    char *q;
    char *p;

    mtx_push();
    mtx_load((char *)o + 0x63C8);
    mtx_store(D_471CA0 + i);
    ramobj_add(D_471C48 + o->no * 0xA00);
    mtx_load((char *)o + 0x6368);
    q = D_471CE8;
    p = q + i;
    mtx_store(p + 0x58);
    ramobj_add(q + o->no * 0xA00);
    mtx_pop();
}
