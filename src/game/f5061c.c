/* FUNC 0x5061C 0x3C */
extern int D_FF980000;
extern int D_274A0C;
extern char D_3179F8[];
extern void F_50658(char *);
extern void F_506BC(void);

void F_5061C(void)
{
    D_274A0C = D_FF980000;
    F_50658(D_3179F8);
    F_506BC();
}
