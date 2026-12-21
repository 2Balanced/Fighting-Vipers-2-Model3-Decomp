/* RODATA 0xA1DC8 */
#include "vec.h"

/* Which way a body that flies or lies is facing

   player_set_state cannot tell it from the direction of the steps then, so it looks at the
   chest and at both feet. Each table has the two axes of that part of the body that are asked,
   the second when the first one points up or down. */

const Vec3 chest_axes[] = {
    {0, -1.0},
    {1.0},
};

const Vec3 foot_axes[] = {
    {0, 0, 1.0},
    {0, 1.0},
};
