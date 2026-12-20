/* FUNC 0x68F10 0xFC */
#include "player.h"

register Player *g asm("r14");

extern float length2(float, float);
extern int atan2_angle(float, float);

/* A piece turns while it flies, about the axes its flags name; on the ground it takes its angles of
   rest. */
void armor_piece_turn(ArmorPiece *p)
{
    short x, y, z, d;
    int flags;

    flags = p->flag;
    if (flags & 2) {
        if (flags & 0x100)
            x = p->rest_xang;
        else
            x = p->xang;
        if (flags & 0x200)
            y = p->rest_yang;
        else
            y = p->yang;
        if (flags & 0x400)
            z = p->rest_zang;
        else
            z = p->xang;
    } else {
        x = p->xang;
        y = p->yang;
        z = p->zang;
        d = p->turn;
        if (flags & 0x20)
            x += d;
        if (flags & 0x40)
            y += d;
        if (flags & 0x80)
            z += d;
        if (g->chara == 12 || g->chara == 13)
            x = atan2_angle(length2(p->spd.x, p->spd.z), -p->spd.y);
    }
    p->xang = x;
    p->yang = y;
    p->zang = z;
}
