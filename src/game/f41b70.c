/* FUNC 0x41B70 0x1D0 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

/* Event 11: is to go on with another move if the buttons were pressed since the noted frame. The
   loop never goes back to an earlier frame: without a press in the present one it has no end. No
   move has this event. */
void event_next_on_buttons(int a, int b, ButtonsEvent **pp)
{
    Input t;
    signed char i = g->input_no;
    signed char j = g->look_buttons;
    ButtonsEvent *c = *pp;
    unsigned char v = 0;
    int hit = 0;
    unsigned short m = c->pressed;
    unsigned short n;
    unsigned char k;
    unsigned short x, y;

    while (i != j) {
        i &= 0x3F;
        t = g->inputs[i];
        n = t.pressed & 0xF;
        v = t.held;
        if ((n & m) == m) {
            hit = 1;
            break;
        }
        if (n & 4)
            break;
    }
    if (hit) {
        hit = 0;
        v &= 0xF0;
        k = c->head.n;
        n = c->held;
        if (g->flag & 0x40000000) {
            x = 0x80;
            y = 0x40;
        } else {
            x = 0x40;
            y = 0x80;
        }
        if (k != 0) {
            if (k == 0x17)
                n = x;
            else if (k == 0x16)
                n = y;
            else
                n = 1 << k;
            if (v & n)
                hit = 1;
            n = 0;
        }
        if (n != 0) {
            if (n & 0x100)
                n |= 0x100;
            if (n & 0x200)
                n |= 0x200;
            n &= 0xFF;
            if (v == n)
                hit = 1;
        }
        if (hit) {
            g->follow_kind = 0x1F;
            g->follow_move = c->move;
            g->look_guard = g->look_stick = g->input_seen = (i + 1) & 0x3F;
        }
    }
    *pp = ++c;
}
