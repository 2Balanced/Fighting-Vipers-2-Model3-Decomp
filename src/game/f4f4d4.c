/* FUNC 0x4F4D4 0xF0 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
register Player *s1 asm("r15");

extern ThrowCmd *find_move_command(unsigned short, int);
extern void player_touch_down(int, int);

/* Starts the throw that answers the opponent's attack: both get their parts at once. */
void start_answer_throw(void)
{
    unsigned short v;
    ThrowCmd *p;
    signed char s;
    unsigned short h;

    v = s1->action.h[1];
    p = find_move_command(v, 5);
    s = p->damage;
    h = p->foe_move;
    if (v & 0x8000)
        h ^= 0x8000;
    g->command_first.b[0] = 0xd;
    g->command_first.b[1] = 0;
    g->command_first.s[1] = h;
    s1->command_first.b[0] = 0xc;
    s1->command_first.b[1] = 0;
    s1->command_first.s[1] = v;
    g->pos.y = s1->old_pos.y;
    player_touch_down(g->flag, g->mot_kind);
    if (s != 0)
        s = ((signed char)g->motd_damage >> 1) + s;
    g->motd_damage = s;
    g->mot_kind &= ~0x400;
    s1->flag &= ~0x8000000;
    if (s1->flag & 0x200000)
        g->flag |= 0x2000000;
    else
        g->flag &= ~0x2000000;
}
