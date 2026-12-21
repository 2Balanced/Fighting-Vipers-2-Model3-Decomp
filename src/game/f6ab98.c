/* FUNC 0x6AB98 0x9C */
/* RODATA 0xB24F8 */

extern char entry_name[];

/* Whether the name is one of four that are replaced by FV2. */
int name_is_rude(void)
{
    char buf[4][4] = {"SEX ", "XXX ", "XX  ", "X X "};
    unsigned char i;

    for (i = 0; i < 4; i++)
        if (entry_name[0] == buf[i][0] && entry_name[1] == buf[i][1] && entry_name[2] == buf[i][2])
            return 1;
    return 0;
}
