/* FUNC 0x72AA4 0x54 */
extern int D_5819F8, D_580DA0;
extern unsigned char D_58FDB4;
extern void F_5E010(int);

void F_72AA4(void)
{
    if (D_5819F8 - D_580DA0 > 0x7F) {
        D_580DA0 = D_5819F8;
        D_58FDB4++;
        F_5E010(11);
    }
}
