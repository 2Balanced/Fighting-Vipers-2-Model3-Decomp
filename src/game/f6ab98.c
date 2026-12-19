/* FUNC 0x6AB98 0x9C */
/* RODATA 0xB24F8 */
typedef struct {
    char a, b, c;
} Rec;

extern Rec D_580B44;

int F_6AB98(void)
{
    char buf[4][4] = {"SEX ", "XXX ", "XX  ", "X X "};
    unsigned char i;

    for (i = 0; i < 4; i++)
        if (D_580B44.a == buf[i][0] && D_580B44.b == buf[i][1] && D_580B44.c == buf[i][2])
            return 1;
    return 0;
}
