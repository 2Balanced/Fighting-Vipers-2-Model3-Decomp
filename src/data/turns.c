/* RODATA 0xA1408 */
#include "moves.h"

/* How a fighter turns

   player_turn_by_rule turns a fighter to the opponent, or to another direction, in one of ten
   ways. Angles count 65,536 to a full turn. */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

/* The ten ways: the most it turns in a frame, the largest difference, and what happens beyond
   that: 0 the fighter turns the back, 1 it does not turn, 2 there is no limit. */
const TurnRule turn_rules[] = {
    {910, 24570},
    {364, 10920, 1},
    {728, 10920, 1},
    {910, 24570},
    {910, 16380},
    {3640, 32767, 2},
    {2730, 32767, 2},
    {2730, 32767, 2},
    {1820, 24570},
    {1820, 32767, 2},
};

/* Not used: the same numbers as in wall_jumps (fight_states.c). */
const WallJump wall_jumps_2[] = {
    {1.0, 0, 1226 /* TA_JUMP_SAN */},
    {1.3, 0, 1226 /* TA_JUMP_SAN */},
    {0.2, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, 10, 1226 /* TA_JUMP_SAN */},
    {1.3, 10, 1226 /* TA_JUMP_SAN */},
    {0.2, 10, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {1.0, -1, 1226 /* TA_JUMP_SAN */},
    {1.3, -1, 1226 /* TA_JUMP_SAN */},
    {0.2, -1, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
    {0, 0, 1226 /* TA_JUMP_SAN */},
};

/* The nearest of the four directions, by the upper four bits of an angle. */
const signed char nearest_quarter[] = {0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 0, 0};

/* The four directions as angles. */
const unsigned short quarter_yangs[] = {0, 16384, 32768, 49152};
