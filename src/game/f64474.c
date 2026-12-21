/* FUNC 0x64474 0x90 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern unsigned char board_switches;
extern int cpu_random(unsigned short *);
extern int cpu_start_sequence(unsigned short, unsigned short *);

/* Starts one of the n sequences of a list, by chance. */
int cpu_pick_sequence(unsigned short **table, short n)
{
    int v;
    short r;
    unsigned short *e;

    v = cpu_random(table) & 0xFF;
    r = v % n;

    if (board_switches & 0x80) {
        if (r >= n)
            for (;;) ;
    } else {
        if (r >= n)
            r = 0;
    }

    cur->waza_num = r;
    e = table[r];
    return cpu_start_sequence(e[0], e);
}
