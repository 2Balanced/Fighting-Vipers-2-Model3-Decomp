/* FUNC 0x6FEEC 0x3C */
extern unsigned char D_58145A;
extern void F_70054(int);
extern void F_700D0(void);

/* Two calls in the source: one call with a computed 0/1 compiles branch-free. */
void F_6FEEC(void)
{
    if (D_58145A == 1)
        F_70054(0);
    else
        F_70054(1);
    F_700D0();
}
