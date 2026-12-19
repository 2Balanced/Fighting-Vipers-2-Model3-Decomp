/* FUNC 0x6FE28 0x48 */
extern unsigned char D_58145A;
extern int D_58141C, D_581404;
extern void F_701C8(void);
extern void F_70158(int);

void F_6FE28(void)
{
    if (D_58145A == 3) {
        F_701C8();
        F_70158(D_58141C - D_581404);
    }
}
