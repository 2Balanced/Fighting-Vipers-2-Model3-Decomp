/* FUNC 0x32208 0x12C */
extern int F_33D68(unsigned char, int, int *);
extern void F_335A0();
extern int D_580BEC, D_580E78;
extern int D_300144[], D_580C08[];
extern const unsigned char D_92C34[];

void F_32208(void)
{
    int buf[2];
    int b[2];
    unsigned int i;

    F_33D68(0x77, 0x100, D_580C08);
    b[0] = 0x100;
    F_335A0(buf, b, D_300144, D_580BEC + 9, 0, 0, 0x10, 5, D_580C08);
    for (i = 0; i < 256; i++) {
        b[0] = (D_92C34[i] << 16) | (D_92C34[i] << 8) | D_92C34[i];
        F_335A0(buf, b, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580C08);
    }
    F_33D68(0x77, D_580E78 | 0x4000000, D_580C08);
}
