/* FUNC 0x4AFF4 0x58 */
typedef struct {
    char pad0[0x88];
    int a;                          /* 0x88 */
    char pad1[0xBC - 0x8C];
    int b;                          /* 0xBC */
} Thing;

typedef struct {
    char pad[0xEFC];
    unsigned int flags;             /* 0xEFC */
} Globals;

register Globals *g asm("r14");

extern Thing *D_75124;
extern void F_4B144(void);

void F_4AFF4(void)
{
    Thing *p = D_75124;

    if (!(g->flags & 0x10000)) {
        if (p->a + p->b != 0)
            g->flags |= 0x10000;
        else
            F_4B144();
    }
}
