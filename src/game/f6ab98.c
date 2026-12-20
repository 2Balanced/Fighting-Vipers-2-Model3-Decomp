/* FUNC 0x6AB98 0x9C */
/* RODATA 0xB24F8 */

extern char D_580B44[];

/* Whether the name is one of four that are replaced by FV2. */
int name_is_rude(void)
{
    char buf[4][4] = {"SEX ", "XXX ", "XX  ", "X X "};
    unsigned char i;

    for (i = 0; i < 4; i++)
        if (D_580B44[0] == buf[i][0] && D_580B44[1] == buf[i][1] && D_580B44[2] == buf[i][2])
            return 1;
    return 0;
}
