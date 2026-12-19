/* FUNC 0x559A8 0x5C */
extern int D_580D20, D_2750C0, D_2750BC;
extern void F_55A24(void);
extern void F_55A04(int);

void F_559A8(void)
{
    int i;

    F_55A24();
    for (i = 0; i <= 4; i++)
        F_55A04(i);
    D_580D20 = 0;
    D_2750C0 = 0;
    D_2750BC = 0;
}
