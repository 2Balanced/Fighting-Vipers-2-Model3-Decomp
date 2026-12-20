/* FUNC 0x489A4 0x160 */
/* RODATA 0xA1AF4 */
#include "player.h"

register Player *g asm("r14");

extern void jump_begin(int, int, unsigned char);
extern void jump_set_next(int, int);
extern int set_motion(unsigned short);

/* Start of action 7 (JUMP), or another move asked for during one. */
void start_jump(void)
{
    int b = g->command_arg;
    int c = g->action_arg;
    int a = g->command.w;

    if (g->command.b[0] != g->action.b[0] || !(g->mot_kind & 0x80000)) {
        g->step = 0;
        g->mot_num = 0;
        if (b < 0)
            g->jump_dir = 1.0f;
        else if (b & 0x40000000)
            g->jump_dir = -1.0f;
        else
            g->jump_dir = 0.0f;
        jump_begin(a, b, 0);
        return;
    }
    if (g->step == 0) {
        c &= 0xE0000000;
        b |= c;
        jump_begin(a, b, 1);
        return;
    }
    switch (g->sankaku_step) {
    case 1:
    case 3:
    case 4:
        if ((a & 0x1FFF) && !(b & 0x3000000)) {
            if (b & 0x10000000) {
                jump_set_next(a, b);
            } else {
                g->action.w = a;
                g->action_arg = b;
            }
            return;
        }
        break;
    default:
        if (!(a & 0x1FFF))
            return;
        if (!(b & 0x1000000)) {
            if (b & 0x10000000) {
                jump_set_next(a, b);
                return;
            }
            if (b & 0x400000) {
                g->action.w = a;
                g->action_arg |= b;
                return;
            }
            set_motion(a & 0x1FFF);
        }
        break;
    }
    g->action.w = a;
    g->action_arg = b;
}
