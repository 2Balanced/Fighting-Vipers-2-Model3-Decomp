/* FUNC 0x4F45C 0x78 */
#include "player.h"

register Player *g14 asm("r14");
register Player *g15 asm("r15");

/* Which move can answer the opponent's throw (command 18 of its move), up to the last frame to ask
   for it. Two bits say that there is still time. While the answer (action 23) waits, nothing
   changes. answer is read at its declaration, before that test: that is why its load sits above the
   beqlr. */
void set_answer_info(void)
{
    int v = g14->answer;
    int w;

    if (g14->command_later.b[0] == 0x17)
        return;
    if (v >= 0) {
        w = g15->answer_flags;
        g14->answer = w;
        if (g15->answer_wait2)
            g14->answer |= 0x2000000;
        if (g15->answer_wait)
            g14->answer |= 0x4000000;
        if (w == 0)
            return;
    }
    if (g15->answer_until <= g15->mot_coma) {
        g14->answer = 0;
        g15->answer_flags = 0;
    }
}
