/* FUNC 0x71300 0x3FC */
/* RODATA 0xB4190 */
#include "player.h"
#include "stage.h"

register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern Stage *D_8D118[], **D_58FD90;
extern const unsigned char D_B4100[][4][2];
extern unsigned char D_12054C, D_12054D, D_4836E4[], D_48371A[], D_580F00, D_581452, D_58145A, D_58145D, D_58145E, D_58145F, D_58FD9F, D_58FDB8;
extern signed char D_58145C;
extern int D_581404, D_58142C, D_581434, D_58FD94;
extern void survival_choose_match(void), choose_random_stage(void), foe_choose_costume(void);
extern void player_load_textures(unsigned char);
extern signed char random_fighter(unsigned char);

/* The next match: stage, opponent and number of rounds, by how well the last one went. The bonus stage
   also asks for a time below 175 seconds for each round to win, but D_581404 is the time left in the
   last round, 60 seconds at most: a slip of the original. */
void course_choose_match(void)
{
    unsigned char n = 0xFF, m;
    signed char c;
    float d, max;

    c = D_58145C;
    if (D_58145F != 0) {
        survival_choose_match();
        return;
    }
    if (D_580F00 & 0x80) {
        if (c < 1 || c > 9) {
            for (;;)
                ;
        }
    }
    switch (D_58145A) {
    case 3:
        D_581434++;
        D_58142C = D_12054D;
        choose_random_stage();
        n = D_58FD9F;
        break;
    case 1:
    case 2:
        if (D_58145A == 1) {
            max = D_7511C->energy_max;
            d = (float)D_7511C->energy - (float)D_75120->energy;
        } else {
            max = D_75120->energy_max;
            d = (float)D_75120->energy - (float)D_7511C->energy;
        }
        switch (c) {
        case 3:
        case 6:
            if (d > max * 0.5 || D_581452 == 3)
                D_58145D = 1;
            else
                D_58145D = 0;
            break;
        case 7:
            if (D_58145D == 1 && (d > max * 0.5 || D_581452 == 3))
                D_58145D = 1;
            else
                D_58145D = 0;
            break;
        case 8:
            if (D_58145D == 1 && (d > max * 0.5 || D_581452 == 3) && D_581404 < D_58142C * 0x2BC0 && D_58FDB8 == 0) {
                D_58145D = 1;
            } else {
                D_58145C = ++c;
                D_58145D = 0;
            }
            break;
        case 4:
            break;
        case 1:
        case 2:
        case 5:
        case 9:
        default:
            D_58145D = 0;
            break;
        }
        D_4836E4[c] = D_58145D;
        n = D_B4100[c - 1][D_58145D][0];
        m = D_B4100[c - 1][D_58145D][1];
        D_58142C = D_12054C;
        if (D_58145E != 0 && c != 9 && c != 8)
            m = random_fighter(1);
        else
            D_48371A[m] = 1;
        g2 = D_7511C;
        if (D_58145A != 2)
            g2 = g2->enemy;
        g2->chara = m;
        foe_choose_costume();
        if (D_58145A == 1)
            player_load_textures(1);
        else
            player_load_textures(0);
        break;
    case 0:
        break;
    default:
        if (D_580F00 & 0x80) {
            for (;;)
                ;
        }
        break;
    }
    D_58FD9F = n;
    D_58FD90 = &D_8D118[D_58FD9F];
    D_58FD94 = (int)D_8D118[D_58FD9F]->sounds;
}
