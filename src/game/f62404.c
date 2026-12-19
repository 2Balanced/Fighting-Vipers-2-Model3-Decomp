/* FUNC 0x62404 0x74 */
register void *g14 asm("r14");
register void *g15 asm("r15");

extern int *D_7510C;
extern void *D_75120, *D_7511C;
extern void F_62478(void);

void F_62404(void)
{
    void *a, *b;

    if ((*D_7510C & 2) == 0) {
        a = g14;
        b = g15;
        g14 = D_75120;
        g15 = D_7511C;
        F_62478();
        g14 = a;
        g15 = b;
    }
}
