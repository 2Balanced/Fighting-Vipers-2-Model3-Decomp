/* FUNC 0x66E54 0xB0 */
extern int D_581950;
extern int D_581738;
extern unsigned char D_2797A8;
extern void F_6B3C(int);

void F_66E54(void)
{
    int flags = D_581950;

    if ((D_2797A8 | (D_581738 & 0x40000000)) != 0 && !(flags & 2))
        F_6B3C(0x5f8);
    if ((D_2797A8 | (D_581738 & 0x20000000)) != 0 && !(flags & 8))
        F_6B3C(0x5fa);
    if ((D_2797A8 | (D_581738 & 0x10000000)) != 0 && !(flags & 4))
        F_6B3C(0x5f9);
}
