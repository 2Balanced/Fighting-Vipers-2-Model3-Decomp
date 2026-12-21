/* FUNC 0x63308 0x14C */
/* RODATA 0xB19C0 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char match_no;
extern unsigned char cpu_random(void);
extern unsigned int cpu_set_mode(unsigned int, unsigned int);

/* Chooses mode 6 (more than 1.6 away) or 7 when the opponent is close enough for a throw, by
   chance. */
unsigned int cpu_try_throw(unsigned int a)
{
    float d, lim;
    short t = cur->nage_wait;

    if (t != 0) {
        cur->nage_wait = t - 1;
        return a;
    }
    if (a & 0x40)
        return a;
    if (g->nagerenai != 0)
        return a;
    if (g->mot_kind & 0x10000)
        return a;
    if (a & 0x400)
        return a;
    if ((a & 0x4000) && !(g2->mot_kind2 & 0x10000))
        return a;
    d = g->en_dist;
    if (match_no != 8) {
        if (d > 2.0)
            return a;
    } else {
        if ((a & 0x80) || (g2->mot_kind2 & 0x10000))
            lim = 1.8f;
        else
            lim = 1.5f;
        if (d > lim)
            return a;
    }
    if (cpu_random() > cur->rate.nage)
        cur->nage_wait = (short)cur->level_wait.nage >> 2;
    else {
        cur->nage_wait = (short)cur->level_wait.nage;
        if (d > 1.6)
            a = cpu_set_mode(a, 6);
        else
            a = cpu_set_mode(a, 7);
    }
    return a;
}
