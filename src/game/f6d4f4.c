/* FUNC 0x6D4F4 0x64 */
#include "book.h"

extern Settings bookkeep_assignment;

/* The options as they are at the factory. */
void game_assignments_default(void)
{
    int two = 2;
    int one = 1;

    bookkeep_assignment.matches_1p = two;
    bookkeep_assignment.matches_vs = 3;
    bookkeep_assignment.round_time_1p = 0x1e;
    bookkeep_assignment.round_time_vs = 0x2d;
    bookkeep_assignment.difficulty = two;
    bookkeep_assignment.energy_1p = 0xd2;
    bookkeep_assignment.energy_vs = 0xd2;
    bookkeep_assignment.advertise_sound = one;
    bookkeep_assignment.survival = 0;
    bookkeep_assignment.b31 = one;
    bookkeep_assignment.b32 = 0;
    bookkeep_assignment.vs_finish = 0;
    bookkeep_assignment.super_ko = one;
    bookkeep_assignment.b39 = 0;
    bookkeep_assignment.bike_logo = one;
}
