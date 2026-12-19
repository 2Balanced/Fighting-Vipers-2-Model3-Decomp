/* FUNC 0x48098 0x2C */
register void *g asm("r14");
register void *h asm("r15");

extern void F_480C4(void *);

void F_48098(void)
{
    F_480C4(g);
    F_480C4(h);
}
