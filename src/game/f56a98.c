/* FUNC 0x56A98 0xB8 */
extern void F_A030(void);
extern void F_333F4(int *, int *, int);
extern void F_33518(int);

void F_56A98(int *a, int *b, int n)
{
    int i;
    int m;
    int r;

    m = n / 0x8000;
    r = n % 0x8000;
    for (i = 0; i < m; i++) {
        F_A030();
        F_333F4(a, b, 0x8000);
        F_33518(2);
        b += 0x8000;
        a += 0x8000;
    }
    F_A030();
    F_333F4(a, b, r);
    F_33518(2);
}
