/* RODATA 0xB3EA0 */
#include "text.h"

/* Lines of the screen that clears the battery memory */

/* Place and text of the lines. The cursor stands at the second or the third. */
const TextLine backup_clear_lines[] = {
    {23, 3, "BACKUP DATA CLEAR"},
    {25, 22, "YES(CLEAR)"},
    {25, 24, "NO (CANCEL)"},
    {16, 45, "PRESS SERVICE BUTTON TO SELECT"},
    {20, 46, "AND PRESS TEST BUTTON"},
};
