/* FUNC 0x53A8C 0x44 */
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

extern MotionData CROM_MOTIONS[];
extern void motion_unpack_keys(int, int, int, MotionData *);

/* Unpacks the keys for the weapon's two bones. The table is named through a local pointer: with the
   array itself the compiler folds the -1 into its address. */
void weapon_unpack_motion(void)
{
    MotionData *e = CROM_MOTIONS;

    motion_unpack_keys(0x21, 2, (int)g->weapon_nodes, &e[g->weapon_motion - 1]);
}
