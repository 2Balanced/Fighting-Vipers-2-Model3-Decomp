/* FUNC 0x688D0 0x184 */
/* RODATA 0xB21D8 */
#include "player.h"

register Player *g asm("r14");

extern const float armor_piece_speeds[];
extern const unsigned short armor_piece_yangs[];
extern float cos_angle(short), sin_angle(short);
extern float length2(float, float);
extern int atan2_angle(float, float);

/* The speed with which a piece starts. */
void armor_piece_start(ArmorPiece *p)
{
    int i = g->piece_no;
    short a = g->piece_angle;
    short b;
    float r, x, y, z, d;

    r = g->piece_speed;
    b = g->yang + (armor_piece_yangs[i] + g->attk_angle);
    d = armor_piece_speeds[i];
    g->piece_no = (i + 1) & 0x1F;
    x = r * cos_angle(a) + d;
    y = r * sin_angle(a) + d;
    z = x * cos_angle(b);
    x = -x * sin_angle(b);
    y += 2.0 / p->weight * 0.2 * y;
    p->spd.z = z;
    p->spd.y = y;
    p->spd.x = x;
    if (g->chara == 12 || g->chara == 13) {
        p->xang = atan2_angle(length2(x, z), -y);
        p->yang = atan2_angle(x, -z) + 0x4000;
    }
}
