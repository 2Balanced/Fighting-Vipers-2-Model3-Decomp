/* FUNC 0x5F340 0x864 */
/* DATA 0x279691 */
#include "book.h"
#include "pad.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Bookkeeping bookkeep;
extern Pad player_pads[];
extern const float select_start_x[2];
extern signed char entry_cursors[], entry_last_cursors[], entry_costumes[], entry_last_costumes[],
    entry_kept_cursors[];
extern float entry_start_x[];
extern int entry_still_times[];
extern int entry_timer;
extern unsigned char board_switches, entry_players;
extern int entry_split_costumes(void);
extern void entry_show_fighters(int), entry_show_fighter(void);

unsigned char kuhn_shown = 0;
unsigned char delsol_shown = 0;
unsigned char entry_found_now = 0;

/* Moves the cursor and changes the costume. Hidden fighters appear by the bookkeeping, or with up
   held at the edge. */
void entry_move_cursor(void)
{
    Entry *o = cur;

    entry_kept_cursors[o->no] = entry_kept_cursors[o->no];
    entry_last_cursors[o->no] = entry_cursors[o->no];
    entry_last_costumes[o->no] = entry_costumes[o->no];
    entry_still_times[0]++;
    entry_still_times[1]++;
    if ((board_switches & 0xC0) == 0xC0) {
        if (player_pads[o->no].repeated & 0x800) {
            entry_cursors[o->no]--;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] < 0)
                entry_cursors[o->no] = 0xE;
        }
        if (player_pads[o->no].repeated & 0x400) {
            entry_cursors[o->no]++;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] > 0xE)
                entry_cursors[o->no] = 0;
        }
    } else if (bookkeep.kuhn_found != 0 || kuhn_shown != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            entry_cursors[o->no]--;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] < 0)
                entry_cursors[o->no] = 0xC;
        }
        if (player_pads[o->no].repeated & 0x400) {
            entry_cursors[o->no]++;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] > 0xC)
                entry_cursors[o->no] = 0;
        }
    } else if (bookkeep.delsol_found != 0 && bookkeep.bonus_won != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            if ((player_pads[o->no].held & 0x200) && entry_cursors[o->no] == 0 && entry_timer > 0x480) {
                entry_cursors[o->no] = 0xC;
                kuhn_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]--;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] < 0)
                    entry_cursors[o->no] = 0xB;
            }
        }
        if (player_pads[o->no].repeated & 0x400) {
            if ((player_pads[o->no].held & 0x200) && entry_timer > 0x480 && entry_cursors[o->no] == 0xA) {
                entry_cursors[o->no] = 0xC;
                kuhn_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]++;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] > 0xB)
                    entry_cursors[o->no] = 0;
            }
        }
    } else if (bookkeep.delsol_found != 0 || delsol_shown != 0) {
        if (player_pads[o->no].repeated & 0x800) {
            entry_cursors[o->no]--;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] < 0)
                entry_cursors[o->no] = 0xB;
        }
        if (player_pads[o->no].repeated & 0x400) {
            entry_cursors[o->no]++;
            entry_start_x[o->no] = select_start_x[o->no];
            if (entry_cursors[o->no] > 0xB)
                entry_cursors[o->no] = 0;
        }
    } else {
        if (player_pads[o->no].repeated & 0x800) {
            if ((player_pads[o->no].held & 0x200) && entry_cursors[o->no] == 0 && entry_timer > 0x480) {
                entry_cursors[o->no] = 0xB;
                delsol_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]--;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] < 0)
                    entry_cursors[o->no] = 0xA;
            }
        }
        if (player_pads[o->no].repeated & 0x400) {
            if ((player_pads[o->no].held & 0x200) && entry_timer > 0x480 && entry_cursors[o->no] == 0xA) {
                entry_cursors[o->no] = 0xB;
                delsol_shown = 1;
                entry_found_now = 1;
            }
            if (entry_found_now == 0) {
                entry_cursors[o->no]++;
                entry_start_x[o->no] = select_start_x[o->no];
                if (entry_cursors[o->no] > 0xA)
                    entry_cursors[o->no] = 0;
            }
        }
    }
    entry_found_now = 0;
    if (entry_cursors[0] != entry_cursors[1] || (entry_players & 3) != 3) {
        if (player_pads[o->no].pressed & 0x200)
            entry_costumes[o->no] = !entry_costumes[o->no];
        if (player_pads[o->no].pressed & 0x100)
            entry_costumes[o->no] = !entry_costumes[o->no];
    }
    if (entry_cursors[o->no] != entry_last_cursors[o->no])
        entry_still_times[o->no] = 0;
    if (entry_costumes[o->no] != entry_last_costumes[o->no] ||
        entry_cursors[o->no] != entry_last_cursors[o->no]) {
        o->flag &= ~0x20;
        if (entry_cursors[0] == entry_cursors[1]) {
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
