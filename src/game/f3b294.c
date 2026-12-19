/* FUNC 0x3B294 0x74 */
extern void F_3B6E4(void);
extern void F_3B85C(int);
extern void F_3B448(void);
extern void F_3B658(void);
extern void F_3B6B4(void);
extern void F_3B8EC(void);
extern void F_3B308(void);
extern int D_274644, D_274654, D_F1180008;

void F_3B294(void)
{
    D_274644 = 0xEF;
    D_F1180008 = 0xEF;
    D_274654 = 0x300;
    F_3B6E4();
    F_3B85C(0);
    F_3B85C(1);
    F_3B85C(2);
    F_3B85C(3);
    F_3B448();
    F_3B658();
    F_3B6B4();
    F_3B8EC();
    F_3B308();
}
