/* FUNC 0x38784 0x44 */
extern void F_5A3C4(void);
extern void F_5E968(void);
extern unsigned char D_2742E4;

void F_38784(void)
{
    F_5A3C4();
    if (D_2742E4 == 0) {
        F_5E968();
        D_2742E4 = 1;
    }
}
