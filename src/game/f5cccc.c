/* FUNC 0x5CCCC 0x48 */
extern unsigned char D_58145A;
extern void F_5D918(int, int);
extern void F_5D7EC(void);

void F_5CCCC(void)
{
    if (D_58145A == 1)
        F_5D918(0x99, 0);
    else
        F_5D918(0, 0x99);
    F_5D7EC();
}
