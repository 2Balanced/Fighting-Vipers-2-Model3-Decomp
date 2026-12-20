/* FUNC 0x5B188 0xD4 */
extern unsigned char D_58145A, D_581457, D_58145C, D_58145F;
extern void draw_picture(int, short, short, short);

/* WINNER between two players, else YOU WIN or YOU LOSE. */
void draw_winner(void)
{
    int v;

    v = 0x2F;
    if (D_58145A != 3) {
        if (D_58145A == 1 && D_581457 == 0)
            v = 0x31;
        else if (D_58145A == 1 && D_581457 == 1)
            v = 0x30;
        else if (D_58145A == 2 && D_581457 == 1)
            v = 0x31;
        else if (D_58145A == 2 && D_581457 == 0)
            v = 0x30;
    }
    if (v == 0x30) {
        if (D_58145C != 8 || D_58145F != 0)
            draw_picture(0x30, 7, 0x25, 0);
    } else
        draw_picture(v, 7, 0x25, 0);
}
