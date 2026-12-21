/* RODATA 0xA1780 */
#include "vec.h"

/* The direction of each wall

   Seen from the middle of the arena: wall 0 is at -z, wall 1 at +x, wall 2 at +z, wall 3 at -x. */

/* The walls 0 to 3. */
const Vec3 wall_directions[] = {
    {0, 0, -1.0},
    {1.0},
    {0, 0, 1.0},
    {-1.0},
};
