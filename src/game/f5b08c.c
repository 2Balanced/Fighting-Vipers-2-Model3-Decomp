/* FUNC 0x5B08C 0xFC */
extern unsigned char D_58145F, D_58145C, D_581456;
extern unsigned int D_5813F0;
extern void F_5EC74(void);
extern void F_3BA30(int, int, int, int);

void F_5B08C(void)
{
    if (D_58145F == 0) {
        if (D_5813F0 & 0x8000000) {
            F_5EC74();
        } else {
            F_3BA30(0x2d, 0xd, 0xf, 0);
            F_3BA30(D_581456 + 0x18, 0x29, 0x17, 0);
        }
    } else {
        unsigned char a = (unsigned)D_58145C / 10;
        unsigned char b = (unsigned)D_58145C % 10;
        F_3BA30(0x2d, 0xd, 0xf, 0);
        if (a == 0) {
            F_3BA30(b + 0x18, 0x29, 0x17, 0);
        } else {
            F_3BA30(a + 0x18, 0x29, 0x17, 0);
            F_3BA30(b + 0x23, 0x30, 0x17, 0);
        }
    }
}
