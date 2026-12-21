/* DATA 0x274ED8 */
/* Pairs of bones for a mirrored motion

   In the mirror image left and right change places. A pair has the bone of either side and
   which of its values change their sign (1 for x, 2 for y, 4 for z). */

/* Pairs that exchange their angles: the two bones and which angles change their sign. */
int mirror_angle_pairs[] = {
    26, 11, 3,
    27, 12, 3,
    28, 13, 3,
    29, 14, 3,
    31, 16, 3,
    32, 17, 3,
    33, 18, 3,
    34, 19, 3,
    55, 46, 3,
    56, 47, 3,
    54, 45, 3,
    57, 48, 3,
    59, 50, 6,
    60, 51, 6,
};

/* Pairs that exchange their places: the two bones and which values change their sign. */
int mirror_place_pairs[] = {
    0, 0, 1,
    1, 1, 1,
    4, 4, 1,
    9, 9, 1,
    30, 15, 1,
    33, 18, 4,
    58, 49, 1,
};

int mirror_weapon_signs = 1;

float smooth_limit = 0.625;
