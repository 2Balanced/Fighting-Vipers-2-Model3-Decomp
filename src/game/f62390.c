/* FUNC 0x62390 0x74 */
#include "player.h"
#include "task.h"

extern Entry *D_75108;
extern Player *D_7511C, *D_75120;
register Player *g asm("r14");
register Player *g2 asm("r15");
extern void cpu_step(void);

/* One frame of the task "cpu0". */
void cpu0_step(void)
{
    Player *save14, *save15;

    if ((D_75108->flag & 2) == 0) {
        save14 = g;
        save15 = g2;
        g = D_7511C;
        g2 = D_75120;
        cpu_step();
        g = save14;
        g2 = save15;
    }
}
