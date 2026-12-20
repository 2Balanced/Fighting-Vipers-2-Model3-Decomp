/* FUNC 0x50868 0xC0 */
/* DATA 0x274A78 */
typedef struct {
    void (*a)(void);               /* 0x0 */
    void (*b)(void);               /* 0x4 */
} Entry;                           /* 0x8 */

register int *cur asm("r12");
register int *base1 asm("r14");
register int *base2 asm("r15");

extern int *D_7511C, *D_75120;
extern int D_274A14;
extern char D_3179EC[], D_3179F8[];
extern void F_50928(char *, char *, void (*)(void));

extern void F_50684();
extern void F_506BC();
extern void F_506F4();
extern void F_5072C();
extern void F_50760();
extern void F_50798();

/* What the two players do, by D_274A14: a routine for each. */
Entry D_274A78[] = {
    {F_50684, F_506BC},
    {F_506F4, F_5072C},
    {F_50760, F_50798},
};

void F_50868(void)
{
    int idx;
    void (*val0)(void), (*val1)(void);

    cur = D_7511C;
    base1 = D_7511C;
    base2 = D_75120;

    idx = D_274A14;
    val0 = D_274A78[idx].a;
    val1 = D_274A78[idx].b;

    F_50928(D_3179EC, D_3179F8, val0);

    cur = D_75120;
    base1 = D_75120;
    base2 = D_7511C;

    F_50928(D_3179F8, D_3179EC, val1);

    base1 = D_7511C;
    base2 = D_75120;
}
