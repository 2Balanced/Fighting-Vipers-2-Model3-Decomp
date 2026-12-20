/* FUNC 0x716FC 0x100 */
/* RODATA 0xB4150 */
#include "player.h"
#include "stage.h"

extern unsigned char D_58145A, D_58145C, D_58145F, D_581460;
extern int D_58142C, D_58FD90, D_58FD94;
extern unsigned char D_58FD9F;

extern Player *D_75120, *D_7511C;
extern Stage *D_8D118[];

extern void foe_choose_costume(void);
extern void player_load_textures(int);

const unsigned char D_B4150[] = {
    1, 10, 5, 7, 11, 4, 6, 2, 0, 3, 8, 9, 1, 10, 5, 7, 11, 4, 6, 2, 0, 3, 8, 9, 14, 9, 1, 9,
    10, 9, 5, 9, 7, 9, 11, 9, 4, 9, 6, 9, 2, 9, 0, 9, 3, 9, 8, 9, 13, 12, 9, 9, 9, 9, 9, 9, 9,
    9, 9, 9, 0, 0, 0, 0,
};

/* The next match in the survival mode, by a list of its own. */
void survival_choose_match(void)
{
    Player *p;
    unsigned char idx;

    if (D_58145A == 1)
        p = D_75120;
    else
        p = D_7511C;
    idx = D_58145C;
    D_58142C = 1;
    D_58FD9F = D_581460;
    D_58FD90 = (int)&D_8D118[D_581460];
    D_58FD94 = (int)D_8D118[D_581460]->sounds;

    p->chara = (idx <= 0x3A) ? D_B4150[idx - 1] : 9;
    foe_choose_costume();

    if (D_58145C == 1 || D_58145F == 2)
        player_load_textures(0);
    if (D_58145C == 1 || D_58145F == 1)
        player_load_textures(1);
}
