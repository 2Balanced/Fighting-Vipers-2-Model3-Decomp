/* FUNC 0x5B2F4 0x5C */
extern int D_5819F8;
extern void F_3BA30(int, int, int, int);
extern void F_3BDB8(int, int, int, int);

void F_5B2F4(void)
{
    int v = D_5819F8 & 0x1F;

    if (v <= 0x18)
        F_3BA30(0x45, 0x15, 0x29, 0);
    else
        F_3BDB8(0x45, 0x15, 0x29, 0);
}
