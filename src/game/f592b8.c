/* FUNC 0x592B8 0xC8 */
#include "player.h"

extern void mtx_push(void);
extern void mtx_load(char *);
extern void mtx_store(char *);
extern void mtx_pop(void);
extern void ramobj_add();
extern char cloth_objects[];

/* SANMAN's two pieces, which follow two bones. */
void player_draw_sanman_cloth(Player *o)
{
    int i = o->no * 0xA00;
    char *q;
    char *p;

    mtx_push();
    mtx_load((char *)o + 0x63C8);
    mtx_store(cloth_objects + 0x58 + i);
    ramobj_add(cloth_objects + o->no * 0xA00);
    mtx_load((char *)o + 0x6368);
    q = cloth_objects + 0xA0;
    p = q + i;
    mtx_store(p + 0x58);
    ramobj_add(q + o->no * 0xA00);
    mtx_pop();
}
