/* FUNC 0x59C2C 0x1F8 */
/* RODATA 0xB0F20 */
#include "player.h"

extern Player *player0_ptr, *player1_ptr;
extern const unsigned short energy_bar_ends_1[], energy_bar_ends_2[];
extern void draw_picture(int, int, int, int);

/* Draws both energy bars. */
void draw_energy_bars(void)
{
    unsigned short t[16] = {
        0x47, 0x48, 0x49, 0x4A, 0x4B, 0x4C, 0x4D, 0x4E,
        0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57, 0x58
    };
    unsigned short i, n, r;
    int w, w2;

    draw_picture(0x50, 4, 3, 0);
    draw_picture(0x5A, 0x22, 3, 0);
    w = player0_ptr->energy;
    w *= 0xB0;
    w /= player0_ptr->energy_max;
    n = w / 8;
    r = w % 8;
    if (n > 0x16)
        n = 0x16;
    for (i = 0; i < n; i++)
        draw_picture(0x4F, 0x1A - i, 4, 0);
    if (n < 0x16)
        draw_picture(energy_bar_ends_1[r], 0x1A - i, 4, 0);
    w2 = player1_ptr->energy;
    w2 *= 0xB0;
    w2 /= player1_ptr->energy_max;
    n = w2 / 8;
    r = w2 % 8;
    if (n > 0x16)
        n = 0x16;
    for (i = 0; i < n; i++)
        draw_picture(0x59, i + 0x23, 4, 0);
    if (n < 0x16)
        draw_picture(energy_bar_ends_2[r], i + 0x23, 4, 0);
}
