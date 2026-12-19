/* FUNC 0x6B14C 0x68 */
typedef struct {
    char pad[0xB8];
    unsigned char t;                /* 0xB8 */
} G;

register G *g asm("r14");

extern void F_6B4C0(void);
extern void F_6B544(void);
extern void F_6B43C(void);
extern void F_6B20C(void);

void F_6B14C(void)
{
    switch (g->t) {
    case 0:
        F_6B4C0();
        break;
    case 6:
        F_6B43C();
        break;
    case 5:
        F_6B544();
        break;
    case 11:
        F_6B20C();
        break;
    }
}
