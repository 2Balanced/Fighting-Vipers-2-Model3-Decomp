/* FUNC 0x55054 0x9C */
/* RODATA 0xA25D0 */
extern void F_1FC0(void);
extern void F_213C(void);
extern void F_20D4(void *);
extern void F_81B0(int);
extern void F_54CDC(void *, void *, void *, float, float, float);
extern void F_201C(void);
extern float D_274FDC;
extern char D_33ACAC[], D_33AC4C[], D_33AC7C[];

void F_55054(void)
{
    F_1FC0();
    F_213C();
    F_20D4(D_33ACAC);
    F_81B0(0x1555);
    F_20D4(D_33AC4C);
    F_54CDC(D_33AC7C, D_33ACAC, D_33AC4C, D_274FDC, 0.0f, 0.0f);
    F_201C();
}
