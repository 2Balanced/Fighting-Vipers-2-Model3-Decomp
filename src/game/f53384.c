/* FUNC 0x53384 0xA0 */
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

extern char D_30E074[], D_30E078[], D_30E07C[];
extern MotionData D_FF980008[];
extern void motion_unpack_keys(int, int, int, MotionData *);
extern int stopwatch1_read();
extern int stopwatch1_start();

/* Unpacks the keys of motion n for all bones. */
void motion_unpack(int n)
{
    g->keys_used = 0;
    stopwatch1_read(D_30E074);
    stopwatch1_start();
    stopwatch1_read(D_30E078);
    stopwatch1_start();
    {
        /* named through a local pointer here, so the table address is
           built at the point of use and the -1 stays in the index */
        MotionData *e = D_FF980008;

        motion_unpack_keys(0, 0x40, (int)g->nodes, &e[n - 1]);
    }
    stopwatch1_read(D_30E07C);
    stopwatch1_start();
}
