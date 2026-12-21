/* FUNC 0x5D2A0 0x3C0 */
/* RODATA 0xB11E0 */
#include "player.h"

extern char loose_armor_upper_0[], loose_armor_lower_0[], loose_armor_upper_1[], loose_armor_lower_1[],
    loose_armor_upper_2[], loose_armor_lower_2[];
extern char loose_armor_upper_3[], loose_armor_lower_3[], loose_armor_upper_4[], loose_armor_lower_4[],
    loose_armor_upper_5[], loose_armor_lower_5[];
extern char loose_armor_upper_6[], loose_armor_lower_6[], loose_armor_upper_7[], loose_armor_lower_7[],
    loose_armor_upper_8[], loose_armor_lower_8[];
extern char loose_armor_upper_9[], loose_armor_lower_9[], loose_armor_upper_10[], loose_armor_lower_10[],
    loose_armor_upper_11[], loose_armor_lower_11[];
extern char loose_armor_upper_12[], loose_armor_lower_12[], loose_armor_upper_13[], loose_armor_lower_13[],
    loose_armor_upper_14[], loose_armor_lower_14[];
extern char loose_armor_upper_15[], loose_armor_lower_15[], lost_armor_upper_0[], lost_armor_lower_0[],
    lost_armor_upper_1[], lost_armor_lower_1[];
extern char lost_armor_upper_2[], lost_armor_lower_2[], lost_armor_upper_3[], lost_armor_lower_3[],
    lost_armor_upper_4[], lost_armor_lower_4[];
extern char lost_armor_upper_5[], lost_armor_lower_5[], lost_armor_upper_6[], lost_armor_lower_6[],
    lost_armor_upper_7[], lost_armor_lower_7[];
extern char lost_armor_upper_8[], lost_armor_lower_8[], lost_armor_upper_9[], lost_armor_lower_9[],
    lost_armor_upper_10[], lost_armor_lower_10[];
extern char lost_armor_upper_11[], lost_armor_lower_11[], lost_armor_upper_12[], lost_armor_lower_12[],
    lost_armor_upper_13[], lost_armor_lower_13[];
extern char lost_armor_upper_14[], lost_armor_lower_14[], lost_armor_upper_15[], lost_armor_lower_15[];
extern Player *player0_ptr, *player1_ptr;
extern short armor_glow_step;

extern void copy_tile_colors(char *, int, int, int);

/* The halves of the body figure glow where the armour is loose or gone. */
void glow_armor_colors(void)
{
    char *a[30] = {
        loose_armor_upper_0, loose_armor_upper_1, loose_armor_upper_2, loose_armor_upper_3,
        loose_armor_upper_4, loose_armor_upper_5,
        loose_armor_upper_6, loose_armor_upper_7, loose_armor_upper_8, loose_armor_upper_9,
        loose_armor_upper_10, loose_armor_upper_11,
        loose_armor_upper_12, loose_armor_upper_13, loose_armor_upper_14, loose_armor_upper_15,
        loose_armor_upper_14, loose_armor_upper_13,
        loose_armor_upper_12, loose_armor_upper_11, loose_armor_upper_10, loose_armor_upper_9,
        loose_armor_upper_8, loose_armor_upper_7,
        loose_armor_upper_6, loose_armor_upper_5, loose_armor_upper_4, loose_armor_upper_3,
        loose_armor_upper_2, loose_armor_upper_1,
    };
    char *b[30] = {
        loose_armor_lower_0, loose_armor_lower_1, loose_armor_lower_2, loose_armor_lower_3,
        loose_armor_lower_4, loose_armor_lower_5,
        loose_armor_lower_6, loose_armor_lower_7, loose_armor_lower_8, loose_armor_lower_9,
        loose_armor_lower_10, loose_armor_lower_11,
        loose_armor_lower_12, loose_armor_lower_13, loose_armor_lower_14, loose_armor_lower_15,
        loose_armor_lower_14, loose_armor_lower_13,
        loose_armor_lower_12, loose_armor_lower_11, loose_armor_lower_10, loose_armor_lower_9,
        loose_armor_lower_8, loose_armor_lower_7,
        loose_armor_lower_6, loose_armor_lower_5, loose_armor_lower_4, loose_armor_lower_3,
        loose_armor_lower_2, loose_armor_lower_1,
    };
    char *c[30] = {
        lost_armor_upper_0, lost_armor_upper_1, lost_armor_upper_2, lost_armor_upper_3, lost_armor_upper_4,
        lost_armor_upper_5,
        lost_armor_upper_6, lost_armor_upper_7, lost_armor_upper_8, lost_armor_upper_9, lost_armor_upper_10,
        lost_armor_upper_11,
        lost_armor_upper_12, lost_armor_upper_13, lost_armor_upper_14, lost_armor_upper_15,
        lost_armor_upper_14, lost_armor_upper_13,
        lost_armor_upper_12, lost_armor_upper_11, lost_armor_upper_10, lost_armor_upper_9, lost_armor_upper_8,
        lost_armor_upper_7,
        lost_armor_upper_6, lost_armor_upper_5, lost_armor_upper_4, lost_armor_upper_3, lost_armor_upper_2,
        lost_armor_upper_1,
    };
    char *e[30] = {
        lost_armor_lower_0, lost_armor_lower_1, lost_armor_lower_2, lost_armor_lower_3, lost_armor_lower_4,
        lost_armor_lower_5,
        lost_armor_lower_6, lost_armor_lower_7, lost_armor_lower_8, lost_armor_lower_9, lost_armor_lower_10,
        lost_armor_lower_11,
        lost_armor_lower_12, lost_armor_lower_13, lost_armor_lower_14, lost_armor_lower_15,
        lost_armor_lower_14, lost_armor_lower_13,
        lost_armor_lower_12, lost_armor_lower_11, lost_armor_lower_10, lost_armor_lower_9, lost_armor_lower_8,
        lost_armor_lower_7,
        lost_armor_lower_6, lost_armor_lower_5, lost_armor_lower_4, lost_armor_lower_3, lost_armor_lower_2,
        lost_armor_lower_1,
    };
    Player *p;
    int n;

    p = player0_ptr;
    if (p->armor_flag & 4)
        n = 2;
    else
        n = p->armor_flag & 1;
    switch (n) {
    case 1:
        copy_tile_colors(a[armor_glow_step], 1, 0, 0x14);
        copy_tile_colors(a[armor_glow_step], 2, 0, 0x14);
        break;
    case 2:
        copy_tile_colors(c[armor_glow_step], 1, 0, 0x14);
        copy_tile_colors(c[armor_glow_step], 2, 0, 0x14);
        break;
    }
    if (p->armor_flag & 8)
        n = 2;
    else
        n = (p->armor_flag >> 1) & 1;
    switch (n) {
    case 1:
        copy_tile_colors(b[armor_glow_step], 1, 1, 0x14);
        copy_tile_colors(b[armor_glow_step], 2, 1, 0x14);
        break;
    case 2:
        copy_tile_colors(e[armor_glow_step], 1, 1, 0x14);
        copy_tile_colors(e[armor_glow_step], 2, 1, 0x14);
        break;
    }
    p = player1_ptr;
    if (p->armor_flag & 4)
        n = 2;
    else
        n = p->armor_flag & 1;
    switch (n) {
    case 1:
        copy_tile_colors(a[armor_glow_step], 3, 0, 0x14);
        copy_tile_colors(a[armor_glow_step], 4, 0, 0x14);
        break;
    case 2:
        copy_tile_colors(c[armor_glow_step], 3, 0, 0x14);
        copy_tile_colors(c[armor_glow_step], 4, 0, 0x14);
        break;
    }
    if (p->armor_flag & 8)
        n = 2;
    else
        n = (p->armor_flag >> 1) & 1;
    switch (n) {
    case 1:
        copy_tile_colors(b[armor_glow_step], 3, 1, 0x14);
        copy_tile_colors(b[armor_glow_step], 4, 1, 0x14);
        break;
    case 2:
        copy_tile_colors(e[armor_glow_step], 3, 1, 0x14);
        copy_tile_colors(e[armor_glow_step], 4, 1, 0x14);
        break;
    }
    armor_glow_step++;
    if (armor_glow_step > 0x1D)
        armor_glow_step = 0;
}

/* The step after n of the thirty in which the body figure glows. Nothing calls it. */
int next_armor_color(short n)
{
    n++;
    if (n >= 0x1E)
        n = 0;
    return n;
}
