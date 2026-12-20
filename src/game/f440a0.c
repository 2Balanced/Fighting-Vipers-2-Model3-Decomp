/* FUNC 0x440A0 0x98 */
/* DATA 0x2748C8 */
#include "player.h"

extern unsigned char *D_7F9CC[];
extern void player();

extern Player *D_7511C[];
extern Player *D_75120[];

Player **D_2748C8[] = {D_7511C, D_75120};

/* Puts fighter "type" at a place, so that the task begins anew there. */
void player_place(signed char type, float x, float y, float z, short f_c)
{
    Player *obj;
    unsigned char *p;

    obj = *D_2748C8[type];
    obj->routine = player;
    obj->parts_on_ground = 0;
    obj->on_ground = 0;
    obj->parts_below = 0;
    obj->below_floor = 0;
    obj->no = type;
    obj->pos.x = x;
    obj->pos.y = y;
    obj->pos.z = z;
    obj->yang = f_c;
    obj->flag |= 1;
    p = D_7F9CC[obj->chara];
    obj->texture_no = p[obj->color * 2 + 0x67];
    obj->more_texture_no = p[obj->color * 2 + 0x6b];
}
