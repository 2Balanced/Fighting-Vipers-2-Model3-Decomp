/* FUNC 0x73FF0 0x88 */
extern short D_580DF4, D_29290A, D_580DD8, D_29290C;
extern int *D_274DB4[];
extern void F_74078(int *);

void F_73FF0(void)
{
    int i;
    int *p;

    D_580DF4 += D_29290A;
    D_580DD8 += D_29290C;
    for (i = 0; i < 8; i++) {
        p = D_274DB4[i];
        if (*p != 0)
            F_74078(p);
    }
}
