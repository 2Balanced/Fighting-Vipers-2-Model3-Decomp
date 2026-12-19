/* FUNC 0x556A8 0x34 */
register void *g asm("r14");

extern void *D_7511C, *D_75120;
extern void F_556DC(void);

void F_556A8(void)
{
    g = D_7511C;
    F_556DC();
    g = D_75120;
    F_556DC();
}
