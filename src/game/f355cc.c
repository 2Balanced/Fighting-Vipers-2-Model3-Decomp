/* FUNC 0x355CC 0x110 */
/* RODATA 0xA0A78 */
register int *cur asm("r12"), *g asm("r14"), *g2 asm("r15");

extern char D_274284[];
extern int D_580BEC, D_110498;
extern int D_300288[], D_580C6C[];
extern unsigned int F_1F90(char *, char *);
extern void F_35090(int, int, int, int, int, int, int, int, int, int *, int, int);
extern void F_A030(void);
extern void F_33554(int, int, int, void *, int);
extern int F_33518(int);

void F_355CC(void)
{
    unsigned int i;

    for (;;) {
        switch (F_1F90("Culling Memory Main Menu", D_274284)) {
        case 0:
            F_35090(0x80000, D_580BEC + 0x14, 0, 0, 0x12, D_580BEC + 0x20, 0, 0, 0x13, D_580C6C, D_110498, 0);
            break;
        case 1:
            break;
        case 2:
            F_A030();
            for (i = 0; i < 0x80000; i += 0x400)
                F_33554(2, 3, i, D_300288, 0x400);
            F_33518(2);
            break;
        default:
            return;
        }
    }
}
