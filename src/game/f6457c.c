/* FUNC 0x6457C 0x104 */
#include "cpu.h"
#include "player.h"

register Cpu *cur asm("r12");
register Player *g asm("r14");

extern void cpu_read_step(int, unsigned char *);
extern void cpu_press(unsigned char, signed char);
extern void cpu_stop_sequence(void);

/* One frame of the sequence: holds the buttons of a step for its time, then takes the next. */
void cpu_run_sequence(void)
{
    int f = cur->csw_flag;
    unsigned char a = cur->csw_level;
    signed char b = cur->csw_point;
    unsigned char c = cur->csw_timer;
    unsigned char out[2];
    short t;
    int n;

    if (!(f & 6)) {
        cpu_stop_sequence();
        return;
    }
    if (f & 0x20) {
        if (g->chara == 0xC) {
            if (cur->csw_level != 0) {
                cpu_press(0, 1);
                return;
            }
        } else {
            if (cur->cpu_flag & 1) {
                cpu_press(0, 1);
                return;
            }
        }
        f &= ~0x20;
        f |= 2;
    }
    if (f & 2) {
        n = b;
        f &= ~2;
        f |= 4;
        t = cur->waza_no;
        cur->csw_flag = f;
        if (t == 0 || t > 0x2AB)
            cur->waza_no = 1;
    } else {
        if (c != 0) {
            cpu_press(a, c);
            return;
        }
        n = b + 1;
        cur->csw_point = n;
    }
    cpu_read_step(n, out);
    if (cur->csw_flag & 8) {
        cpu_stop_sequence();
        return;
    }
    cpu_press(out[0], out[1]);
}
