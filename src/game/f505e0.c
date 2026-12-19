/* FUNC 0x505E0 0x3C */
extern int D_FF980000;
extern int D_274A0C;
extern char D_3179EC[];
extern void F_50658(char *);
extern void F_50684(void);

void F_505E0(void)
{
    D_274A0C = D_FF980000;
    F_50658(D_3179EC);
    F_50684();
}
