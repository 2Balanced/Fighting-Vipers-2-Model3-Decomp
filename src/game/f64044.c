/* FUNC 0x64044 0xDC */
/* RODATA 0xB1A20 */
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern void cpu_start_sequence(int, int);
extern void cpu_end_mode(void);
extern void cpu_set_mode(int, int);
extern void cpu_stop_sequence(void);

/* Mode 10 (yoke): ducks under a high attack, jumps over a low one if there is time, and guards
   against all others. */
void cpu_mode_dodge(int flags)
{
    short d;
    unsigned char v;

    if (flags & 0x4000) {
        v = h->attk_point;
        if (g->action.b[0] != 0xf) {
            switch (v) {
            case 0:
            case 7:
                cpu_start_sequence(0x299, 0);
                cpu_end_mode();
                break;
            case 2:
            case 5:
            case 6:
                d = h->motd_main - h->mot_coma;
                if (d > 6 && g->en_dist < 1.6) {
                    cpu_start_sequence(0x2a1, 0);
                    cpu_end_mode();
                } else {
                    cpu_set_mode(flags, 9);
                }
                break;
            case 1:
            case 3:
            case 4:
                cpu_set_mode(flags, 9);
                break;
            }
            return;
        }
    }
    cpu_end_mode();
    cpu_stop_sequence();
}
