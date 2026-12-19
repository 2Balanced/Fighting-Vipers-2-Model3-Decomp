/* FUNC 0x50D5C 0x28 */
extern int D_115768;
extern char *D_7511C;
extern int D_580CB0;

register char *r14base asm("r14");

void F_50D5C(void)
{
    r14base = D_7511C;
    D_580CB0 = *(int *)(r14base + 0xDD4) + D_115768 * 20;
}
