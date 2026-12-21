/* FUNC 0x48B88 0x194 */
/* RODATA 0xA1B00 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float stage_gravity;
extern JumpCmd *find_move_command(unsigned short, unsigned char);
extern unsigned short jump_move(int, int);
extern int set_motion(unsigned short);
extern void jump_set_next(int, int);

/* Starts the jump or its attack. */
void jump_begin(int a, int b, unsigned char c)
{
    unsigned short id = g->command.h[1];
    Chara *s = g->chara_data;
    JumpCmd *e;
    short t;
    int n;

    if (b & 0x20000000)
        n = s->short_jump_time;
    else if (b & 0x800000)
        n = 0x28;
    else
        n = s->jump_time;
    g->air_time = n;
    if (id == 0 || (e = find_move_command(id, 3)) == 0 || (t = e->off) == 0)
        id = jump_move(a, b);
    if (id != g->mot_num) {
        t = g->mot_coma;
        set_motion(id);
        if (!(g->mot_kind & 0x80000)) {
            a &= 0xFFFF;
            g->step = 1;
            g->action.w = a;
            g->action_arg = b;
            return;
        }
        if (c != 0) {
            short m = g->jump_off;

            if (t > m)
                t = m;
            g->mot_coma = t;
            g->mot_comaf = t;
        }
    }
    if (b & 0x8000000) {
        float x = g2->gpos.x;
        float y = g2->gpos.y;
        float z = g2->gpos.z;

        g->target.x = x;
        g->target.y = y;
        g->target.z = z;
        g->gravity = stage_gravity;
    }
    if (b & 0x10000000) {
        jump_set_next(a, b);
        return;
    }
    g->action.w = a;
    g->action_arg = b;
}
