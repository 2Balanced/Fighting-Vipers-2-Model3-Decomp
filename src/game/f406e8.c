/* FUNC 0x406E8 0x78C */
#include "move.h"
#include "moves.h"
#include "player.h"

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int frame_count;
extern int set_motion(unsigned short);
extern ThrowCmd *find_move_command(unsigned short, unsigned char);
extern void player_take_off(int, int), player_start_throw(ThrowCmd *);

/* Settles what happens when one of the two asks for a throw or anything else that takes both, and
   gives the other one the second part. */
void players_match_throws(void)
{
    Player *p = g, *q = g2;
    unsigned char a, b;

    if (g->command_first.b[0] == 0xC)
        return;
    if (g2->command_first.b[0] == 0xC)
        return;
    a = g->command.b[0];
    b = g2->command.b[0];
    if (g->action.b[0] == 0x29 || g2->action.b[0] == 0x29) {
        unsigned char c = g->command.b[3], d = g2->command.b[3];

        if (c != 0 && (a == 0 || a == 0x2B)) {
            switch (b) {
            case 0xC:
            case 0x1E:
            case 0x29:
            case 0x2D:
                break;
            default:
                g->flag &= ~0x8000000;
                g2->flag &= ~0x8000000;
                g->mot_kind &= 0x5FFFFFFF;
                g2->mot_kind &= 0x5FFFFFFF;
                if (g2->command.w == 0)
                    g2->command.w = 0x1000000;
                return;
            }
        }
        if (d != 0 && (b == 0 || b == 0x2B)) {
            switch (a) {
            case 0xC:
            case 0x1E:
            case 0x29:
            case 0x2D:
                break;
            default:
                g->flag &= ~0x8000000;
                g2->flag &= ~0x8000000;
                g->mot_kind &= 0x5FFFFFFF;
                g2->mot_kind &= 0x5FFFFFFF;
                if (g->command.w == 0)
                    g->command.w = 0x1000000;
                return;
            }
        }
        if ((g->action.b[0] == 0x29 || g->action.b[0] == 0x2A) && !(g2->action.b[0] == 0x29 || g2->action.b[0] == 0x2A)) {
            g->action.w = 0;
            g->flag &= ~0x8000000;
            g->mot_kind &= 0x5FFFFFFF;
        }
        if ((g2->action.b[0] == 0x29 || g2->action.b[0] == 0x2A) && !(g->action.b[0] == 0x29 || g->action.b[0] == 0x2A)) {
            g2->action.w = 0;
            g2->flag &= ~0x8000000;
            g2->mot_kind &= 0x5FFFFFFF;
        }
    }
    if (a == 0x2D || b == 0x2D) {
        if (a != 0x2D) {
            g = q;
            g2 = p;
        }
        g->flag |= 0x8000000;
        g2->command.b[0] = 0x2E;
        g2->cancel_back = g->cancel_back;
        return;
    }
    if (a == 0x1A || b == 0x1A) {
        unsigned char c, d;

        if (a != 0x1A) {
            g = q;
            g2 = p;
        }
        c = g2->command.b[0];
        d = g2->action.b[0];
        if (c == 0x16 || c == 0x14 || d == 0x16 || d == 0x14) {
            g2->command.w = 0x1000000;
            g2->mot_kind &= 0x7FFFFFFF;
            return;
        }
        g = p;
        g2 = q;
    }
    if (a == 0x16 || b == 0x16) {
        int w, t, u, v;
        short n;

        if (a != 0x16) {
            g = q;
            g2 = p;
        }
        w = g->flag;
        t = g->mot_kind;
        u = g2->flag;
        w = (w & ~0x2000000) | (u & 0x2000000);
        w = (w & ~0x200000) | (u & 0x200000);
        v = g2->mot_kind;
        g->flag = w;
        t = (t & ~0x400) | (v & 0x400);
        g->mot_kind = t;
        set_motion(g->command.h[1]);
        g->caught_motion = g2->mot_num;
        n = g2->motd_main - g->reversal_rest;
        g->reversal_end = n;
        n--;
        if (n > g2->mot_coma) {
            g2->command.w = g->attk_bits + 0xD000000;
            return;
        }
        g2->command_later.w = g->attk_bits + 0xD000000;
        g = p;
        g2 = q;
    }
    if (a == 0x17 || b == 0x17) {
        MoveList *c;
        ThrowCmd *r;

        if (a != 0x17) {
            g = q;
            g2 = p;
        }
        c = g->moves;
        if (g2->answer_flags & 0x8000000)
            g->yang = -g->en_dir_yang;
        else
            g->yang = g->en_dir_yang;
        g2->yang = g2->en_dir_yang;
        g->mov_yang = 0;
        g2->mov_yang = 0;
        g->mot_kind &= ~0x2000000;
        g2->mot_kind &= ~0x2000000;
        if (g2->answer_flags & 0x40000000) {
            r = find_move_command(g->command.h[1] & 0x1FFF, 5);
            if (r == 0)
                return;
            if (g2->answer_flags & 0x10000000) {
                g->command.b[0] = 0x29;
                g2->command.w = r->foe_move + 0x2A000000;
            } else {
                g->command.b[0] = 0xC;
                g2->command.w = r->foe_move + 0xD000000;
            }
            player_start_throw(r);
            return;
        } else {
            r = find_move_command(c->catch[0], 5);
            if (r == 0)
                return;
            g->command.w = c->catch[0] + 0x29000000;
            g2->command.w = r->foe_move + 0x2A000000;
        }
        player_start_throw(r);
        return;
    }
    if (a == 0x26 || b == 0x26) {
        ThrowCmd *r;

        if (a == 0x26 && b == 0x26) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x26) {
            g = q;
            g2 = p;
        }
        if (g2->mot_kind & 0x8000000) {
            g->command.w = 0;
            return;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0x27;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
        return;
    }
    if (a == 0x22 || b == 0x22) {
        ThrowCmd *r;

        if (a == 0x22 && b == 0x22) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x22) {
            g = q;
            g2 = p;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0x25;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move + 0x4000;
        g2->gravity = g->gravity;
        if (!(g2->mot_kind & 0x80000)) {
            Player *t = g;

            g = g2;
            g2 = t;
            player_take_off(g->flag, g->mot_kind);
            g2 = g;
            g = t;
            g2->mot_kind |= 0x80000;
        }
        player_start_throw(r);
        return;
    }
    if (a == 0x29 || b == 0x29) {
        ThrowCmd *r;

        if (a == 0x29 && b == 0x29) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x29) {
            g = q;
            g2 = p;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0x2A;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
        return;
    }
    if (a == 0x1E || b == 0x1E) {
        ThrowCmd *r;

        if (a == 0x1E && b == 0x1E) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x1E) {
            g = q;
            g2 = p;
        }
        if (g2->mot_kind & 0x8000000) {
            g->command.w = 0;
            return;
        }
        if (g2->flag & 0x4000000) {
            g->command.w = 0x1000000;
            g->mot_kind &= 0x7FFFFFFF;
            return;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0xD;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
        return;
    }
    if (a == 0xC || b == 0xC) {
        ThrowCmd *r;

        if (a == 0xC && b == 0xC) {
            if (frame_count & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0xC) {
            g = q;
            g2 = p;
        }
        if (g2->mot_kind & 0x8000000) {
            g->command.w = 0;
            return;
        }
        r = find_move_command(g->command.h[1], 5);
        if (r == 0)
            return;
        g2->command.b[0] = 0xD;
        g2->command.b[1] = g->command.b[1];
        g2->command.h[1] = r->foe_move;
        player_start_throw(r);
    }
}
