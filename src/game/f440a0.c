/* FUNC 0x440A0 0x98 */
/* DATA 0x2748C8 */
#include "player.h"

extern unsigned char *chara_records[];
extern void player();

extern Player *player0_ptr[];
extern Player *player1_ptr[];

Player **player_place_objects[] = {player0_ptr, player1_ptr};

/* Puts fighter "type" at a place, so that the task begins anew there. */
void player_place(signed char type, float x, float y, float z, short f_c)
{
    Player *obj;
    unsigned char *p;

    obj = *player_place_objects[type];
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
    p = chara_records[obj->chara];
    obj->texture_no = p[obj->color * 2 + 0x67];
    obj->more_texture_no = p[obj->color * 2 + 0x6b];
}
