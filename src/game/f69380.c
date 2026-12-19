/* FUNC 0x69380 0x68 */
register void *g asm("r14");
register void *h asm("r15");

extern void *D_7511C;
extern void *D_75120;
extern void F_67BE4(void);
extern void F_67E20(void *);

void F_69380(void)
{
    register void *a asm("r28");
    register void *b asm("r29");

    a = g;
    b = h;
    g = D_7511C;
    h = D_75120;
    F_67BE4();
    F_67E20(g);
    g = a;
    h = b;
}
