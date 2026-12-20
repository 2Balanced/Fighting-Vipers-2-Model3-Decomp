/* FUNC 0x70158 0x70 */
#include "book.h"

extern Bookkeeping D_11F024;

/* Bookkeeping: how long a round between two players took. Counts it among the times of 0x80 ticks
   each; all from the 32nd on go there. The loop ends by setting i to 32. The limit is a loop
   variable of its own: the compiler does not strength-reduce (i + 1) * 0x80 once i is assigned in
   the loop, so a separate li/addi 0x80 counter is written as one. */
void count_round_time(unsigned int n)
{
    unsigned char i;
    unsigned int lim;

    D_11F024.total += n;
    for (i = 0, lim = 0x80; i <= 32; i++, lim += 0x80) {
        if (n <= lim || i == 31) {
            D_11F024.round_times[i]++;
            i = 32;
        }
    }
}
