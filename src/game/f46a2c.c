/* FUNC 0x46A2C 0x34 */
extern void F_1FC0(void);
extern void F_46A60(void *);
extern void F_201C(void);

register void *g14 asm("r14");
register void *g15 asm("r15");

void F_46A2C(void)
{
    F_1FC0();
    F_46A60(g14);
    F_46A60(g15);
    F_201C();
}
