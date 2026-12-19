/* FUNC 0x67834 0x40 */
extern int D_5810C0;
extern void F_64D8(void);
extern void F_6264(void);

void F_67834(void)
{
    if (D_5810C0 < 0)
        F_64D8();
    else
        D_5810C0 |= 0x80000000;
    F_6264();
}
