/* FUNC 0x62390 0x74 */
#include "player.h"
#include "task.h"

extern Entry *entry1_ptr;
extern Player *player0_ptr, *player1_ptr;
register Player *g asm("r14");
register Player *g2 asm("r15");
extern void cpu_step(void);

/* One frame of the task "cpu0". */
void cpu0_step(void)
{
    Player *save14, *save15;

    if ((entry1_ptr->flag & 2) == 0) {
        save14 = g;
        save15 = g2;
        g = player0_ptr;
        g2 = player1_ptr;
        cpu_step();
        g = save14;
        g2 = save15;
    }
}
