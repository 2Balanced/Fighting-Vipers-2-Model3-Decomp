/* FUNC 0x601D0 0x204 */
/* RODATA 0xB16C8 */
#include "player.h"

extern int tex_send_flag;
extern Player *player0_ptr[2];
extern int *entry1_ptr[2];
extern unsigned char entry_players;
extern void player_place(signed char, float, float, float, short);

extern const float select_x[2];              /* -1, 1 */
extern const unsigned short select_yang[2];  /* 0x4000, 0xC000 */
extern const int select_busy_bits[2];        /* 1, 2 */
extern const int select_busy_bits_2[2];      /* 8, 0x10 */

#define SIDE(n, p) \
    if (!(tex_send_flag & select_busy_bits[n]) && !(tex_send_flag & select_busy_bits_2[n]) && \
        tex_send_flag >= 0) { \
        if (p->flag & 1) { \
            p->pos.y -= 0.5; \
            if (p->pos.y <= p->ypos_adjust + 0.0) \
                p->pos.y = p->ypos_adjust + 0.0; \
        } else if ((entry_players & (1 << n)) || (*entry1_ptr[n] & 2)) { \
            player_place(n, select_x[n], 8.0f, -1.5f, select_yang[n]); \
            return; \
        } \
    } else \
        p->flag &= ~1;

/* The fighters chosen come down to the ground as soon as they are loaded. */
void entry_land_fighters(void)
{
    Player *p;

    p = player0_ptr[0];
    SIDE(0, p)
    p = player0_ptr[1];
    SIDE(1, p)
}
