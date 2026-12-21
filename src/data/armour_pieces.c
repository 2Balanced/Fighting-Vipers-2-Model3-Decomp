/* RODATA 0xB2080 */
/* How armour comes off

   Which blow loosens which half, and how the pieces fly. */

/* By the kind of attack: the half of the armour it can knock off (0 the upper, 1 the lower), and
   the half it wears down (0 the upper, 1 the lower, 2 the lower by a quarter less). */
const signed char attk_point_armor[][2] = {
    {0},
    {0, 2},
    {1, 1},
    {0, 2},
    {1, 1},
    {1, 1},
    {1, 1},
    {0},
    {0},
    {1, 1},
};

/* How a piece that flies off starts to turn, sixteen by turns. */
const unsigned short armor_piece_turns[] = {
    4608, 3584, 4096, 4096, 4096, 4352, 2048, 3840, 63488, 61440, 61440, 61440, 61696, 61952,
    61184, 60928,
};

/* How much the speed of each piece differs. */
const float armor_piece_speeds[] = {
    0.012, 0.008, -0.005, 0.03, 0.021, 0.009, -0.015, -0.003, 0.007, 0.01, -0.006, 0.027,
    -0.002, 0, 0.043, 0.017, 0.005, -0.02, 0.004, 0.025, 0.013, 0.009, 0.016, 0.002, -0.005,
    0.017, 0.011, 0.003, -0.001, 0.009, 0.048, 0.006,
};

/* How much the direction of each piece differs. */
const unsigned short armor_piece_yangs[] = {
    0, 16380, 54616, 41876, 21840, 9100, 61896, 49156, 36416, 38236, 18200, 5460, 43696, 45516,
    47336, 12740, 14560, 1820, 40056, 9100, 58256, 23660, 25480, 27300, 50976, 52796, 3640,
    45516, 7280, 60076, 10920, 63716, 257, 773, 1286, 1543, 2313, 2570, 2829, 3855, 3856, 4113,
    4628, 5140, 5397, 5655,
};
