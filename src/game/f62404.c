/* FUNC 0x62404 0x74 */
#include "player.h"
#include "task.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern Entry *D_7510C;
extern Player *D_75120, *D_7511C;
extern void cpu_step(void);

/* One frame of the task "cpu1". */
void cpu1_step(void)
{
    Player *a, *b;

    if ((D_7510C->flag & 2) == 0) {
        a = g;
        b = g2;
        g = D_75120;
        g2 = D_7511C;
        cpu_step();
        g = a;
        g2 = b;
    }
}
