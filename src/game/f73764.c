/* FUNC 0x73764 0x20 */
register int a asm("r14");
register int b asm("r15");
extern int demo_next_fighter, demo_fighter;

/* Film: the fighter loaded ahead is now the one shown. */
void demo_swap_fighters(void)
{
    int t;

    a = demo_next_fighter;
    t = demo_fighter;
    demo_fighter = a;
    b = t;
    demo_next_fighter = b;
}
