/* FUNC 0x33188 0x104 */
extern int D_798000[];
extern int F_33518(int);
extern void wait_vblank(void);
extern void F_33418(int, int *, unsigned int);

void F_33188(int *s, int b)
{
    int *p = s;
    int a, n;

    F_33518(2);
    wait_vblank();
    a = *p++;
    D_798000[0] = *p++;
    n = 3;
    while (D_798000[0] != -1) {
        if (b == 2)
            D_798000[0] += 0x8000;
        D_798000[1] = *p++ | (b << 24);
        D_798000[2] = *p++;
        F_33418(a, D_798000, n);
        F_33518(2);
        wait_vblank();
        D_798000[0] = *p++;
    }
}
