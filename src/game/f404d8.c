/* FUNC 0x404D8 0x50 */
typedef struct { char pad[0]; } Globals;
register Globals *g asm("r14");
register Globals *h asm("r15");
extern void F_40528(void);

void F_404D8(void)
{
    Globals *t;

    t = g;
    F_40528();
    g = h;
    h = t;
    F_40528();
    h = g;
    g = t;
}
