/* FUNC 0x62404 0x74 */
#include "player.h"
#include "task.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Entry *entry2_ptr;
extern Player *player1_ptr, *player0_ptr;
extern void cpu_step(void);

/* One frame of the task "cpu1". */
void cpu1_step(void)
{
    Player *a, *b;

    if ((entry2_ptr->flag & 2) == 0) {
        a = g;
        b = g2;
        g = player1_ptr;
        g2 = player0_ptr;
        cpu_step();
        g = a;
        g2 = b;
    }
}
