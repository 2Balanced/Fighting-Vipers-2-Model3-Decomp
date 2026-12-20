/* FUNC 0x728C8 0x90 */
extern unsigned char D_581452, D_58FDA3, D_58FDB4;
extern int D_5819F8, D_58FD8C, D_274634, D_75128;
extern void (*D_24474[])();
extern void F_67B94(int);

void F_728C8(void)
{
    if (D_581452 == 3)
        D_24474[D_58FDA3]();
    if (D_5819F8 - D_58FD8C > 0xdf) {
        F_67B94(D_75128);
        D_274634 = 0;
        D_58FDB4++;
    }
}
