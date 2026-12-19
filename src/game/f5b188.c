/* FUNC 0x5B188 0xD4 */
extern unsigned char D_58145A, D_581457, D_58145C, D_58145F;
extern void F_3BA30(int, short, short, short);

void F_5B188(void)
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
            F_3BA30(0x30, 7, 0x25, 0);
    } else
        F_3BA30(v, 7, 0x25, 0);
}
