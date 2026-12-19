/* FUNC 0x5EA98 0x94 */
extern unsigned char D_279653;
extern int D_5819F8;
extern int F_3BC18(int, int, int, int, int);
extern int D_B1528[];

void F_5EA98(void)
{
    int buf[14];

    memcpy(buf, D_B1528, 0x38);
    F_3BC18(buf[D_279653], 0x25, 0x1a, 0x20, 0);
    if (D_5819F8 & 3) {
        D_279653++;
        if ((D_279653 & 0xFF) > 0xd)
            D_279653 = 0;
    }
}
