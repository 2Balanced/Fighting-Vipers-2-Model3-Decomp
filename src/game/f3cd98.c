/* FUNC 0x3CD98 0x11C */
extern void F_20694(int, int);
extern void F_20980(char *, int);
extern unsigned char D_120557;
extern char D_274414[];

void F_3CD98(void)
{
    int v;

    F_20694(0x1D, 1);
    F_20694(0x57, 3);
    F_20694(0x14, 4);
    F_20694(0x1B, 7);
    F_20694(0x1E, 0xE);
    F_20694(0x1F, 0x12);
    F_20694(0x52, 0x13);
    F_20694(0x53, 0x14);
    F_20694(0x3F, 0x15);
    F_20694(0x41, 8);
    if (D_120557 == 0) {
        F_20694(0x51, 0x1D);
        v = 0x42;
    } else {
        F_20694(0x50, 0x1D);
        v = 0x4E;
    }
    F_20694(v, 0x20);
    F_20694(0x49, 0x25);
    F_20694(0x47, 0x26);
    F_20694(0xD, 0x2E);
    F_20694(0x59, 0x2F);
    F_20694(0x9, 0x30);
    F_20980(D_274414, 0x2F);
}
