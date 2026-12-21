/* FUNC 0x411CC 0x84 */
/* RODATA 0xA13EC */
#include "move.h"

extern MoveHead *moves[];
extern int CROM_MOTION_COUNT;

/* How many bytes each command in the data of a motion takes (motion_commands has their
   routines). The search ends at command 0 or 8. */
const unsigned char move_command_sizes[] = {
    12, 4, 8, 24, 20, 8, 8, 4, 4, 16, 8, 12, 4, 4, 16, 4, 4, 8, 12, 16, 8, 4, 4, 8, 12, 8, 4,
    0,
};

/* Looks in the data of move a for command b. Returns its place, or 0. */
unsigned char *find_move_command(unsigned short a, unsigned char b)
{
    unsigned int i = (a - 1) & 0x1FFF;
    unsigned char *p;
    unsigned char c;

    if (i >= (unsigned short)CROM_MOTION_COUNT)
        return 0;
    p = (unsigned char *)moves[i];
    p += sizeof(MoveHead);
    for (;;) {
        c = *p;
        if (c == b)
            return p;
        if (c == 0 || c == 8)
            return 0;
        p += move_command_sizes[c];
    }
}
