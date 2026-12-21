/* FUNC 0x601D0 0x204 */
/* RODATA 0xB16C8 */
#include "player.h"

extern int D_2750B8;
extern Player *D_7511C[2];
extern int *D_75108[2];
extern unsigned char entry_players;
extern void player_place(signed char, float, float, float, short);

extern const float D_B1618[2];            /* -1, 1 */
extern const unsigned short D_B1620[2];   /* 0x4000, 0xC000 */
extern const int D_B1624[2];              /* 1, 2 */
extern const int D_B162C[2];              /* 8, 0x10 */

#define SIDE(n, p) \
    if (!(D_2750B8 & D_B1624[n]) && !(D_2750B8 & D_B162C[n]) && D_2750B8 >= 0) { \
        if (p->flag & 1) { \
            p->pos.y -= 0.5; \
            if (p->pos.y <= p->ypos_adjust + 0.0) \
                p->pos.y = p->ypos_adjust + 0.0; \
        } else if ((entry_players & (1 << n)) || (*D_75108[n] & 2)) { \
            player_place(n, D_B1618[n], 8.0f, -1.5f, D_B1620[n]); \
            return; \
        } \
    } else \
        p->flag &= ~1;

/* The fighters chosen come down to the ground as soon as they are loaded. */
void entry_land_fighters(void)
{
    Player *p;

    p = D_7511C[0];
    SIDE(0, p)
    p = D_7511C[1];
    SIDE(1, p)
}
