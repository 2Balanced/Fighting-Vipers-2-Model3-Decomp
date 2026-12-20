/* FUNC 0x487E4 0x30 */
#include "player.h"

register Player *g asm("r14");

extern void start_action(void);

/* Start of action 24 (YOKE), unless the number of the attack dodged last equals the fighter's own
   count of attacks. */
void start_dodge(void)
{
    if (g->dodged_no != g->attack_no)
        start_action();
}
