/* FUNC 0x38410 0x58 */
extern int D_274634, D_58FD5C, D_274654;
extern unsigned char D_2742E4;
extern void F_3B5E4(void);
extern void F_3CA90(void);

void F_38410(void)
{
    D_274634 = 1;
    F_3B5E4();
    D_58FD5C |= 0x2000;
    F_3CA90();
    D_2742E4 = 0;
    D_274654 = 0x300;
}
