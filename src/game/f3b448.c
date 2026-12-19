/* FUNC 0x3B448 0x50 */
extern char D_F1000000[];
extern void F_2033C(char *, int, int);
extern void F_20694(int, int);
extern void F_3CD98(void);

void F_3B448(void)
{
    F_2033C(D_F1000000, 0x3D800, 0);
    F_20694(0, 0);
    F_20694(0x12, 0x32);
    F_3CD98();
}
