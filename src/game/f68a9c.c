/* FUNC 0x68A9C 0x15C */
/* RODATA 0xB21E8 */
#include "player.h"

extern int atan2_angle(float, float);
extern float cos_angle(int), sin_angle(int);

/* Moves a piece out of the way of all bones of a fighter that are low enough. */
void armor_piece_push(ArmorPiece *p, Player *q)
{
    float x = p->pos.x;
    float y;
    float z = p->pos.z;
    float r = p->radius;
    float rr = r * r;
    float (*e)[12] = q->mtx[0];
    signed char n = 24;
    float dx, dz;
    short a;

    y = p->height + r;
    while ((unsigned int)n-- > 0) {
        if ((*e)[10] < y) {
            dx = x - (*e)[9];
            dz = z - (*e)[11];
            if (dx * dx + dz * dz < rr) {
                a = atan2_angle(dx, dz);
                dx = r * cos_angle(a);
                dz = r * sin_angle(a);
                dx *= 0.1;
                dz *= 0.1;
                x += dx;
                z += dz;
            }
        }
        e++;
    }
    p->pos.x = x;
    p->pos.z = z;
}
