/* FUNC 0x55FD8 0x98 */
extern int D_580D24, D_580D30, D_2750BC, D_2750D8;
extern int D_33ACDC[];
extern void F_56070(int *, int);
extern void F_55A24(void);

int F_55FD8(void)
{
    int *tbl = D_33ACDC;
    int i = D_580D24;
    int *a = &tbl[i * 4];
    int b = *a;

    if (i != D_580D30) {
        F_56070(a, b);
        if (D_2750BC == 0) {
            D_2750D8 = 0x63;
            D_580D24 = D_580D24 + 1;
            if (D_580D24 > 0xff)
                D_580D24 = D_2750BC;
        }
        return 1;
    }
    F_55A24();
    return 0;
}
