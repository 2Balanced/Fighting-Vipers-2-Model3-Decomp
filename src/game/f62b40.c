/* FUNC 0x62B40 0xE8 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern void cpu_end_mode(void);

/* Counts the waiting times of the computer player down, and notes for how long it can't act yet. */
void cpu_count_down(void)
{
    int f;
    short v;

    f = cur->cpu_flag;
    v = 0;
    if (f & 1) {
        if (g->down_counter != 0)
            v = g->down_counter;
        else
            v = g->motd_follow2 - g->mot_coma;
    }
    cur->dont_act = v;
    cur->land = (f < 0) ? g->land_time : 0;
    v = cur->wait;
    if (v != 0) {
        cur->wait = --v;
        if (v == 0)
            cpu_end_mode();
        else
            f &= ~6;
    }
    v = cur->backdash;
    if (v != 0)
        cur->backdash = v - 1;
    v = cur->guard_wait;
    if (v != 0)
        cur->guard_wait = v - 1;
    else
        f |= 0x8000;
    v = cur->down_wait;
    if (v != 0)
        cur->down_wait = v - 1;
    cur->cpu_flag = f;
}
