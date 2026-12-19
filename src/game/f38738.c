/* FUNC 0x38738 0x4C */
extern unsigned int D_274634;
extern unsigned char D_279655;
extern unsigned int D_58FD5C;
extern void F_3B5E4(void);
extern void F_3D7AC(void);

void F_38738(void)
{
    D_274634 = 1;
    D_279655 = 0;
    F_3B5E4();
    F_3D7AC();
    D_58FD5C |= 0x2000;
}
