/* FUNC 0x5F340 0x864 */
/* DATA 0x279691 */
#include "book.h"
#include "pad.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Bookkeeping D_11F024;
extern Pad D_3179CC[];
extern const float D_B1610[2];
extern signed char D_279668[], D_27966C[], D_279670[], D_279674[], D_27967C[];
extern float D_279680[];
extern int D_279694[];
extern int D_581408;
extern unsigned char D_580F00, D_58FDAA;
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
    if ((D_580F00 & 0xC0) == 0xC0) {
        if (D_3179CC[o->no].repeated & 0x800) {
            D_279668[o->no]--;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] < 0)
                D_279668[o->no] = 0xE;
        }
        if (D_3179CC[o->no].repeated & 0x400) {
            D_279668[o->no]++;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] > 0xE)
                D_279668[o->no] = 0;
        }
    } else if (D_11F024.kuhn_found != 0 || D_279691 != 0) {
        if (D_3179CC[o->no].repeated & 0x800) {
            D_279668[o->no]--;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] < 0)
                D_279668[o->no] = 0xC;
        }
        if (D_3179CC[o->no].repeated & 0x400) {
            D_279668[o->no]++;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] > 0xC)
                D_279668[o->no] = 0;
        }
    } else if (D_11F024.delsol_found != 0 && D_11F024.bonus_won != 0) {
        if (D_3179CC[o->no].repeated & 0x800) {
            if ((D_3179CC[o->no].held & 0x200) && D_279668[o->no] == 0 && D_581408 > 0x480) {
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
        if (D_3179CC[o->no].repeated & 0x400) {
            if ((D_3179CC[o->no].held & 0x200) && D_581408 > 0x480 && D_279668[o->no] == 0xA) {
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
        if (D_3179CC[o->no].repeated & 0x800) {
            D_279668[o->no]--;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] < 0)
                D_279668[o->no] = 0xB;
        }
        if (D_3179CC[o->no].repeated & 0x400) {
            D_279668[o->no]++;
            D_279680[o->no] = D_B1610[o->no];
            if (D_279668[o->no] > 0xB)
                D_279668[o->no] = 0;
        }
    } else {
        if (D_3179CC[o->no].repeated & 0x800) {
            if ((D_3179CC[o->no].held & 0x200) && D_279668[o->no] == 0 && D_581408 > 0x480) {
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
        if (D_3179CC[o->no].repeated & 0x400) {
            if ((D_3179CC[o->no].held & 0x200) && D_581408 > 0x480 && D_279668[o->no] == 0xA) {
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
    if (D_279668[0] != D_279668[1] || (D_58FDAA & 3) != 3) {
        if (D_3179CC[o->no].pressed & 0x200)
            D_279670[o->no] = !D_279670[o->no];
        if (D_3179CC[o->no].pressed & 0x100)
            D_279670[o->no] = !D_279670[o->no];
    }
    if (D_279668[o->no] != D_27966C[o->no])
        D_279694[o->no] = 0;
    if (D_279670[o->no] != D_279674[o->no] || D_279668[o->no] != D_27966C[o->no]) {
        o->flag &= ~0x20;
        if (D_279668[0] == D_279668[1]) {
            if (D_58FDAA & 1) {
                if (D_58FDAA & 2) {
                    entry_show_fighters(entry_split_costumes());
                    return;
                }
            }
        }
        entry_show_fighter();
    }
}
