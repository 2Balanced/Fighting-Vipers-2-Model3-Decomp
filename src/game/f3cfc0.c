/* FUNC 0x3CFC0 0x11C */
extern void F_2074C(int, int);
extern void F_20980(char *, int);
extern unsigned char D_120557;
extern char D_274414[];

void F_3CFC0(void)
{
    int v;

    F_2074C(0x1D, 1);
    F_2074C(0x57, 3);
    F_2074C(0x14, 4);
    F_2074C(0x1B, 7);
    F_2074C(0x1E, 0xE);
    F_2074C(0x1F, 0x12);
    F_2074C(0x52, 0x13);
    F_2074C(0x53, 0x14);
    F_2074C(0x3F, 0x15);
    F_2074C(0x41, 8);
    if (D_120557 == 0) {
        F_2074C(0x51, 0x1D);
        v = 0x42;
    } else {
        F_2074C(0x50, 0x1D);
        v = 0x4E;
    }
    F_2074C(v, 0x20);
    F_2074C(0x49, 0x25);
    F_2074C(0x47, 0x26);
    F_2074C(0xD, 0x2E);
    F_2074C(0x59, 0x2F);
    F_2074C(0x9, 0x30);
    F_20980(D_274414, 0x2F);
}
