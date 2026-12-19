/* FUNC 0x5CF20 0xBC */
extern unsigned char D_581452, D_581453, D_581456;
extern unsigned char D_581896[];

void F_5CF20(void)
{
    if (D_581453 == 2)
        D_581896[D_581456] = 0xFF;
    else if (D_581452 == 3) {
        if (D_581453 == 0)
            D_581896[D_581456] = 2;
        else
            D_581896[D_581456] = 4;
    } else if (D_581453 == 0)
        D_581896[D_581456] = 1;
    else
        D_581896[D_581456] = 3;
}
