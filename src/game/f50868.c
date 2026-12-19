/* FUNC 0x50868 0xC0 */
typedef struct {
    int a;
    int b;
} Entry;

register int *cur asm("r12");
register int *base1 asm("r14");
register int *base2 asm("r15");

extern int *D_7511C, *D_75120;
extern int D_274A14;
extern char D_3179EC[], D_3179F8[];
extern Entry D_274A78[];
extern void F_50928(char *, char *, int);

void F_50868(void)
{
    int idx;
    int val0, val1;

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
