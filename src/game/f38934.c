/* FUNC 0x38934 0x4C */
extern int D_274634;
extern unsigned char D_293A9C;
extern unsigned int D_58FD5C;
extern void F_3B5E4(void);
extern void F_3D704(void);

void F_38934(void)
{
    D_274634 = 1;
    F_3B5E4();
    F_3D704();
    D_293A9C = 7;
    D_58FD5C |= 0x2000;
}
