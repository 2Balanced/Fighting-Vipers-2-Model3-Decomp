/* FUNC 0x63780 0x78 */
#include "player.h"

register Player *g asm("r14");
extern void cpu_set_mode(int, int);

/* Chooses mode 14 (revise) when it stands turned between 30 and 150 degrees away from the opponent.
   */
void cpu_try_face(unsigned int x)
{
    short d;

    if (x & 0x1000040)
        return;
    if (g->mot_kind & 4)
        return;
    d = (short)(g->act_yang - g->en_dir_yang);
    if ((unsigned short)(d + 0x1553) <= 0x2aa6)
        return;
    if ((unsigned short)(d + 0x6aa3) > 0xd546)
        return;
    cpu_set_mode(x, 0xe);
}
