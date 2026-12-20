/* FUNC 0x72E50 0x3C */
/* DATA 0x2928C8 */
extern unsigned char D_580E08;

extern void F_72E8C();
extern void F_730C4();
extern void F_730E4();
extern void F_736E4();
extern void F_73720();

/* The routines of the demo's five states. */
void (*D_2928C8[])(void) = {F_72E8C, F_730C4, F_730E4, F_736E4, F_73720};

void F_72E50(void)
{
    D_2928C8[D_580E08]();
}
