/* FUNC 0x32334 0x114 */
extern int D_300144[], D_580C08[];
extern int D_580BEC, D_580E78;
extern int F_33D68(unsigned char, int, int *);
extern void F_335A0();

void F_32334(int *p)
{
    int d[2], s[2];
    unsigned int i;

    F_33D68(0x77, 0x100, D_580C08);
    s[0] = 0x100;
    F_335A0(d, s, D_300144, D_580BEC + 9, 0, 0, 0x10, 5, D_580C08);
    for (i = 0; i < 256; i++, p++) {
        s[0] = *p;
        F_335A0(d, s, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580C08);
    }
    F_33D68(0x77, D_580E78 | 0x4000000, D_580C08);
}
