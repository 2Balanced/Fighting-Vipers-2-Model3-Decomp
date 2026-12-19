/* FUNC 0x62390 0x74 */
extern int *D_75108;
extern void *D_7511C, *D_75120;
register void *g14 asm("r14");
register void *g15 asm("r15");
extern void F_62478(void);

void F_62390(void)
{
    void *save14, *save15;

    if ((*D_75108 & 2) == 0) {
        save14 = g14;
        save15 = g15;
        g14 = D_7511C;
        g15 = D_75120;
        F_62478();
        g14 = save14;
        g15 = save15;
    }
}
