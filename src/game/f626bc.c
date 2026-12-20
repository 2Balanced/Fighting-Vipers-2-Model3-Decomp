/* FUNC 0x626BC 0x484 */
/* RODATA 0xB1998 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

/* Puts what the computer player sees of both fighters into the bits of cpu_flag. */
void cpu_look(void)
{
    unsigned int f, a, w, w2;
    unsigned char c, c2;

    cur->old_cpu_flag = cur->cpu_flag;
    a = g->flag;
    w = g->mot_kind;
    c = g->action.b[0];
    f = cur->cpu_flag & 0x408006;
    if (a & 0x20000000)
        f |= 0x80000000;
    if (a & 0x08000000)
        f |= 0x40000000;
    if ((w & 0x28000) == 0x28000)
        f |= 0x20000000;
    if (w & 0x10000)
        f |= 0x10000000;
    if (w & 8)
        f |= 0x08000000;
    if (c == 0x11)
        f |= 0x04000000;
    if (w & 0x800000)
        f |= 0x02000000;
    if (g->mot_kind2 & 0xC0000)
        f |= 0x01000000;
    if (a & 0x400000)
        f |= 0x00800000;
    w2 = g2->mot_kind;
    c2 = g2->action.b[0];
    if (g->motd_kind & 0x800000) {
        int t = g->mot_coma, lo = g->cancel_first, hi = g->cancel_last;

        if (t >= lo && t <= hi)
            f |= 0x00200000;
    }
    if (w2 & 0x2000) {
        unsigned int n = g->answer;

        if (!(n & 0x80000000)) {
            if (n != 0)
                f |= 0x00100000;
        }
    }
    if (!(w & 0x80000000))
        f |= 0x00080000;
    else if ((g->mot_kind2 & 0x80000) && (signed char)g->nagerenai == 0)
        f |= 0x00080000;
    if ((w & 0x80) || g->mash_presses != 0)
        f |= 0x00040000;
    if ((g->en_flag & 0x1000000) && g->en_dist < 2.4 && cur->down_wait == 0)
        f |= 0x00020000;
    if (g->en_nage_flag & 0xC3000000)
        f |= 0x00010000;
    if (g2->mot_num != (unsigned short)g2->old_mot_num) {
        f |= 0x8000;
        f &= ~0x400000;
    }
    if (g2->motd_kind & 0x800000) {
        if (g2->mot_coma < g2->motd_follow1)
            f |= 0x4000;
        else
            f |= 0x80;
    }
    if (w2 & 0x2000)
        f |= 0x2000;
    if (c2 == 0x15 || c2 == 0x20 || c2 == 0x21 || c2 == 0x2F)
        f |= 0x1000;
    if (g2->flag & 0x20000000)
        f |= 0x800;
    if (w2 & 0x28000)
        f |= 0x400;
    if (w2 & 8)
        f |= 0x200;
    if (c2 == 0x11)
        f |= 0x100;
    if (g->en_flag & 0x80000000)
        f |= 0x40;
    if (c2 == 0x28)
        f |= 0x20;
    if (w2 & 0x40000)
        f |= 0x10;
    if ((w & 0x80000000) && !(f & 0x1000000))
        f |= 1;
    cur->cpu_flag = f;
}
