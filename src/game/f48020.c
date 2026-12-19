/* FUNC 0x48020 0x2C */
typedef struct {
    int dummy;
} Globals;

register Globals *g14 asm("r14");
register Globals *g15 asm("r15");

extern void F_4804C(Globals *);

void F_48020(void)
{
    F_4804C(g14);
    F_4804C(g15);
}
