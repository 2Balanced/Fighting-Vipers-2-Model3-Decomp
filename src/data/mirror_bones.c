/* DATA 0x274E18 */
/* Bones of the middle for a mirrored motion

   A motion can be played as its mirror image. Bones in the middle of the body stay and only
   turn the other way: the number of the bone and how its three angles change (0 as it is, 1
   negative, 2 half a turn minus the angle, 3 zero). */

/* The bone, then how each of its three angles changes. A 0 ends the list. */
int mirror_bones[] = {
    0, 0, 1, 1,
    1, 0, 1, 1,
    2, 1, 2, 1,
    3, 0, 1, 0,
    5, 1, 1, 0,
    6, 0, 1, 0,
    8, 0, 0, 2,
    10, 1, 0, 0,
    42, 1, 2, 1,
    0,
};
