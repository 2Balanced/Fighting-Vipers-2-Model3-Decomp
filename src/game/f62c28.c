/* FUNC 0x62C28 0x2AC */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char match_no, board_switches;

#define min(a, b) (short)((a) < (b) ? (a) : (b))

/* How likely each kind of answer is now: from the level, the situation and the hits taken. */
void cpu_set_rates(void)
{
    unsigned short a, b, c, e;
    unsigned char i, *p, *q;
    unsigned short *s, *d;
    unsigned short lim = 0xFF;
    unsigned int f;

    cur->rate.attack = cur->level_rate.attack;
    cur->rate.nage = cur->level_rate.nage;
    cur->rate.guard = cur->level_rate.guard;
    cur->rate.yoke = cur->level_rate.yoke;
    cur->rate.kaeshi = cur->level_rate.kaeshi;
    cur->rate.cancel = cur->level_rate.cancel;
    cur->rate.gacha = cur->level_rate.gacha;
    cur->rate.ukemi = cur->level_rate.ukemi;
    f = cur->cpu_flag;
    if (!(f & 1) && !(cur->csw_flag & 4))
        cur->csw_flag |= 1;
    if (match_no > 2) {
        a = cur->rate.attack;
        b = cur->rate.nage;
        if (f & 0x20) {
            a += 0x30;
            b += 0x30;
        }
        if (f & 0x80)
            a += 0x20;
        if (f & 0x9000100)
            a += 0x10;
        if (g2->mot_kind2 & 0x10000)
            b += 0x20;
        if (g->mot_kind & 4) {
            a += 0x20;
            b = 0;
        }
        if (g2->mot_kind & 4)
            b = 0;
        if (g2->action.b[0] == 0x2B && cur->cpu_rank > 0xE) {
            a = 0;
            b += 0x20;
        }
        cur->rate.attack = min(a, lim);
        cur->rate.nage = min(b, lim);
    }
    if (f & 0x20)
        cur->nage_wait = cur->attack_wait = 0;
    c = cur->rate.ukemi;
    if (g->down_combo_cnt != 0)
        c -= g->down_combo_cnt * (cur->cpu_rank << 3);
    cur->rate.ukemi = min(c, lim);
    e = cur->rate.guard;
    if (g->combo_cnt != 0)
        e += g->combo_cnt * (cur->cpu_rank << 3);
    if (g->mot_kind & 4)
        e = 0;
    cur->rate.guard = min(e, lim);
    if (board_switches & 0x80) {
        for (p = ((unsigned char *)&cur->Drate), q = ((unsigned char *)&cur->rate), i = 0; i < 8; i++, p++, q++) {
            if (*p != 0)
                *q = *p;
        }
        for (s = ((unsigned short *)&cur->Dwait), d = ((unsigned short *)&cur->level_wait), i = 0; i < 3; i++, s++, d++) {
            if (*s != 0)
                *d = *s;
        }
    }
}
