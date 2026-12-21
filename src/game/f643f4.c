/* FUNC 0x643F4 0x80 */
#include "player.h"

register Player *g15 asm("r15");
register Player *g14 asm("r14");

extern unsigned short cpu_low_guard_attacks[];
extern unsigned short cpu_guard_attacks[][4];
extern int cpu_random(void);
extern void cpu_start_sequence(int, int);
extern void cpu_end_mode(void);

/* Mode 15 (ga_kaeshi): another guard attack, by what the opponent strikes with: against the kinds
   2, 5 and 6 one for each fighter, otherwise one of four. The test is a switch: its compare tree
   (2, then the range 5..6) is not what an if chain gives. */
void cpu_mode_guard_attack(void)
{
    int v;

    switch (g15->attk_point) {
    case 2:
    case 5:
    case 6:
        v = cpu_low_guard_attacks[g14->chara];
        break;
    default:
        v = cpu_guard_attacks[g14->chara][cpu_random() & 3];
        break;
    }
    cpu_start_sequence(v, 0);
    cpu_end_mode();
}
