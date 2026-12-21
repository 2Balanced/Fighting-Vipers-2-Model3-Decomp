/* FUNC 0x64694 0xC8 */
#include "cpu.h"

register Cpu *cur asm("r12");

extern unsigned char *sequence_buttons[];
extern unsigned char *sequence_frames[];

/* Reads a step of the sequence; at its end goes on to the next of the list. */
void cpu_read_step(signed char i, unsigned char *out)
{
    unsigned char a, b;
    short v;
    short n;
    short *p;

    if (i > 15) {
        cur->csw_flag |= 8;
        return;
    }
    n = cur->waza_no;
    a = sequence_buttons[n][i];
    b = sequence_frames[n][i];
    if (a == 0xFF || b == 0) {
        if (!(cur->csw_flag & 0x10)) {
            cur->csw_flag |= 8;
            return;
        }
        cur->csw_ptr++;
        cur->csw_point = 0;
        cur->csw_flag |= 0x20;
        if (cur->csw_ptr > 3) {
            cur->csw_flag |= 8;
            return;
        }
        p = cur->csw_tbl;
        v = p[cur->csw_ptr];
        if (v == 0) {
            cur->csw_flag |= 8;
            return;
        }
        cur->waza_no = v;
        a = 0;
        b = 1;
    }
    out[0] = a;
    out[1] = b;
}
