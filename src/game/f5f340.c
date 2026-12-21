/* FUNC 0x5F340 0x864 */
/* DATA 0x279691 */
#include "book.h"
#include "pad.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Bookkeeping D_11F024;
extern Pad player_pads[];
extern const float D_B1610[2];
extern signed char D_279668[], D_27966C[], D_279670[], D_279674[], D_27967C[];
extern float D_279680[];
extern int D_279694[];
extern int entry_timer;
extern unsigned char board_switches, entry_players;
extern int entry_split_costumes(void);
extern void entry_show_fighters(int), entry_show_fighter(void);

unsigned char D_279691 = 0;
unsigned char D_279692 = 0;
unsigned char D_279693 = 0;

/* Moves the cursor and changes the costume. Hidden fighters appear by the bookkeeping, or with up
   held at the edge. */
void entry_move_cursor(void)
{
    Entry *o = cur;

    D_27967C[o->no] = D_27967C[o->no];
    D_27966C[o->no] = D_279668[o->no];
    D_279674[o->no] = D_279670[o->no];
    D_279694[0]++;
    D_279694[1]++;
    if ((board_switches & 0xC0) == 0xC0) {
        if (player_pads[o->no].repeated & 0x800) {
            D_279668[o->no]--;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] < 0)
                D_279668[o->no] = 0xE;
        }
        if (player_pads[o->no].repeated & 0x400) {
            D_279668[o->no]++;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] > 0xE)
                D_279668[o->no] = 0;
        }
    } else if (D_11F024.kuhn_found != 0 || D_279691 != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            D_279668[o->no]--;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] < 0)
                D_279668[o->no] = 0xC;
        }
        if (player_pads[o->no].repeated & 0x400) {
            D_279668[o->no]++;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] > 0xC)
                D_279668[o->no] = 0;
        }
    } else if (D_11F024.delsol_found != 0 && D_11F024.bonus_won != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            if ((player_pads[o->no].held & 0x200) && D_279668[o->no] == 0 && entry_timer > 0x480) {
                D_279668[o->no] = 0xC;
                D_279691 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->no]--;
                D_279680[o->no] = D_B1610[o->no];
                if (D_279668[o->no] < 0)
                    D_279668[o->no] = 0xB;
            }
        }
        if (player_pads[o->no].repeated & 0x400) {
            if ((player_pads[o->no].held & 0x200) && entry_timer > 0x480 && D_279668[o->no] == 0xA) {
                D_279668[o->no] = 0xC;
                D_279691 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->no]++;
                D_279680[o->no] = D_B1610[o->no];
                if (D_279668[o->no] > 0xB)
                    D_279668[o->no] = 0;
            }
        }
    } else if (D_11F024.delsol_found != 0 || D_279692 != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            D_279668[o->no]--;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] < 0)
                D_279668[o->no] = 0xB;
        }
        if (player_pads[o->no].repeated & 0x400) {
            D_279668[o->no]++;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] > 0xB)
                D_279668[o->no] = 0;
        }
    } else {
        if (player_pads[o->no].repeated & 0x800) {
            if ((player_pads[o->no].held & 0x200) && D_279668[o->no] == 0 && entry_timer > 0x480) {
                D_279668[o->no] = 0xB;
                D_279692 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->no]--;
                D_279680[o->no] = D_B1610[o->no];
                if (D_279668[o->no] < 0)
                    D_279668[o->no] = 0xA;
            }
        }
        if (player_pads[o->no].repeated & 0x400) {
            if ((player_pads[o->no].held & 0x200) && entry_timer > 0x480 && D_279668[o->no] == 0xA) {
                D_279668[o->no] = 0xB;
                D_279692 = 1;
                D_279693 = 1;
            }
            if (D_279693 == 0) {
                D_279668[o->no]++;
                D_279680[o->no] = D_B1610[o->no];
                if (D_279668[o->no] > 0xA)
                    D_279668[o->no] = 0;
            }
        }
    }
    D_279693 = 0;
    if (D_279668[0] != D_279668[1] || (entry_players & 3) != 3) {
        if (player_pads[o->no].pressed & 0x200)
            D_279670[o->no] = !D_279670[o->no];
        if (player_pads[o->no].pressed & 0x100)
            D_279670[o->no] = !D_279670[o->no];
    }
    if (D_279668[o->no] != D_27966C[o->no])
        D_279694[o->no] = 0;
    if (D_279670[o->no] != D_279674[o->no] || D_279668[o->no] != D_27966C[o->no]) {
        o->flag &= ~0x20;
        if (D_279668[0] == D_279668[1]) {
            if (entry_players & 1) {
                if (entry_players & 2) {
                    entry_show_fighters(entry_split_costumes());
                    return;
                }
            }
        }
        entry_show_fighter();
    }
}
