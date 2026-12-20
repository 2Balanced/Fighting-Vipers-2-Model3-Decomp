/* FUNC 0x5D2A0 0x3C0 */
/* RODATA 0xB11E0 */
#include "player.h"

extern char D_276E24[], D_276E54[], D_276E84[], D_276EB4[], D_276EE4[], D_276F14[];
extern char D_276F44[], D_276F74[], D_276FA4[], D_276FD4[], D_277004[], D_277034[];
extern char D_277064[], D_277094[], D_2770C4[], D_2770F4[], D_277124[], D_277154[];
extern char D_277184[], D_2771B4[], D_2771E4[], D_277214[], D_277244[], D_277274[];
extern char D_2772A4[], D_2772D4[], D_277304[], D_277334[], D_277364[], D_277394[];
extern char D_2773C4[], D_2773F4[], D_277604[], D_277634[], D_277664[], D_277694[];
extern char D_2776C4[], D_2776F4[], D_277724[], D_277754[], D_277784[], D_2777B4[];
extern char D_2777E4[], D_277814[], D_277844[], D_277874[], D_2778A4[], D_2778D4[];
extern char D_277904[], D_277934[], D_277964[], D_277994[], D_2779C4[], D_2779F4[];
extern char D_277A24[], D_277A54[], D_277A84[], D_277AB4[], D_277AE4[], D_277B14[];
extern char D_277B44[], D_277B74[], D_277BA4[], D_277BD4[];
extern Player *D_7511C, *D_75120;
extern short D_279628;

extern void copy_tile_colors(char *, int, int, int);

/* The halves of the body figure glow where the armour is loose or gone. */
void glow_armor_colors(void)
{
    char *a[30] = {
        D_276E24, D_276E84, D_276EE4, D_276F44, D_276FA4, D_277004,
        D_277064, D_2770C4, D_277124, D_277184, D_2771E4, D_277244,
        D_2772A4, D_277304, D_277364, D_2773C4, D_277364, D_277304,
        D_2772A4, D_277244, D_2771E4, D_277184, D_277124, D_2770C4,
        D_277064, D_277004, D_276FA4, D_276F44, D_276EE4, D_276E84,
    };
    char *b[30] = {
        D_276E54, D_276EB4, D_276F14, D_276F74, D_276FD4, D_277034,
        D_277094, D_2770F4, D_277154, D_2771B4, D_277214, D_277274,
        D_2772D4, D_277334, D_277394, D_2773F4, D_277394, D_277334,
        D_2772D4, D_277274, D_277214, D_2771B4, D_277154, D_2770F4,
        D_277094, D_277034, D_276FD4, D_276F74, D_276F14, D_276EB4,
    };
    char *c[30] = {
        D_277604, D_277664, D_2776C4, D_277724, D_277784, D_2777E4,
        D_277844, D_2778A4, D_277904, D_277964, D_2779C4, D_277A24,
        D_277A84, D_277AE4, D_277B44, D_277BA4, D_277B44, D_277AE4,
        D_277A84, D_277A24, D_2779C4, D_277964, D_277904, D_2778A4,
        D_277844, D_2777E4, D_277784, D_277724, D_2776C4, D_277664,
    };
    char *e[30] = {
        D_277634, D_277694, D_2776F4, D_277754, D_2777B4, D_277814,
        D_277874, D_2778D4, D_277934, D_277994, D_2779F4, D_277A54,
        D_277AB4, D_277B14, D_277B74, D_277BD4, D_277B74, D_277B14,
        D_277AB4, D_277A54, D_2779F4, D_277994, D_277934, D_2778D4,
        D_277874, D_277814, D_2777B4, D_277754, D_2776F4, D_277694,
    };
    Player *p;
    int n;

    p = D_7511C;
    if (p->armor_flag & 4)
        n = 2;
    else
        n = p->armor_flag & 1;
    switch (n) {
    case 1:
        copy_tile_colors(a[D_279628], 1, 0, 0x14);
        copy_tile_colors(a[D_279628], 2, 0, 0x14);
        break;
    case 2:
        copy_tile_colors(c[D_279628], 1, 0, 0x14);
        copy_tile_colors(c[D_279628], 2, 0, 0x14);
        break;
    }
    if (p->armor_flag & 8)
        n = 2;
    else
        n = (p->armor_flag >> 1) & 1;
    switch (n) {
    case 1:
        copy_tile_colors(b[D_279628], 1, 1, 0x14);
        copy_tile_colors(b[D_279628], 2, 1, 0x14);
        break;
    case 2:
        copy_tile_colors(e[D_279628], 1, 1, 0x14);
        copy_tile_colors(e[D_279628], 2, 1, 0x14);
        break;
    }
    p = D_75120;
    if (p->armor_flag & 4)
        n = 2;
    else
        n = p->armor_flag & 1;
    switch (n) {
    case 1:
        copy_tile_colors(a[D_279628], 3, 0, 0x14);
        copy_tile_colors(a[D_279628], 4, 0, 0x14);
        break;
    case 2:
        copy_tile_colors(c[D_279628], 3, 0, 0x14);
        copy_tile_colors(c[D_279628], 4, 0, 0x14);
        break;
    }
    if (p->armor_flag & 8)
        n = 2;
    else
        n = (p->armor_flag >> 1) & 1;
    switch (n) {
    case 1:
        copy_tile_colors(b[D_279628], 3, 1, 0x14);
        copy_tile_colors(b[D_279628], 4, 1, 0x14);
        break;
    case 2:
        copy_tile_colors(e[D_279628], 3, 1, 0x14);
        copy_tile_colors(e[D_279628], 4, 1, 0x14);
        break;
    }
    D_279628++;
    if (D_279628 > 0x1D)
        D_279628 = 0;
}

/* The step after n of the thirty in which the body figure glows. Nothing calls it. */
int next_armor_color(short n)
{
    n++;
    if (n >= 0x1E)
        n = 0;
    return n;
}
