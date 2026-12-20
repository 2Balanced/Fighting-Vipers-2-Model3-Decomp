/* FUNC 0x6D4F4 0x64 */
#include "book.h"

extern Settings D_120520;

/* The options as they are at the factory. */
void game_assignments_default(void)
{
    int two = 2;
    int one = 1;

    D_120520.matches_1p = two;
    D_120520.matches_vs = 3;
    D_120520.round_time_1p = 0x1e;
    D_120520.round_time_vs = 0x2d;
    D_120520.difficulty = two;
    D_120520.energy_1p = 0xd2;
    D_120520.energy_vs = 0xd2;
    D_120520.advertise_sound = one;
    D_120520.survival = 0;
    D_120520.b31 = one;
    D_120520.b32 = 0;
    D_120520.vs_finish = 0;
    D_120520.super_ko = one;
    D_120520.b39 = 0;
    D_120520.bike_logo = one;
}
