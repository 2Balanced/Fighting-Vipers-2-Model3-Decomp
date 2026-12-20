/* RODATA 0xB3EA0 */
/* Lines of the screen that clears the battery memory */

typedef struct {
    signed char x, y;
    char *s;
} Msg;

/* Place and text of the lines. The cursor stands at the second or the third. */
const Msg D_B3EA0[] = {
    {23, 3, "BACKUP DATA CLEAR"},
    {25, 22, "YES(CLEAR)"},
    {25, 24, "NO (CANCEL)"},
    {16, 45, "PRESS SERVICE BUTTON TO SELECT"},
    {20, 46, "AND PRESS TEST BUTTON"},
};
