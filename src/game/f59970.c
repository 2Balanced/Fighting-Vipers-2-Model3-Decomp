/* FUNC 0x59970 0x2BC */
/* DATA 0x27963A */
extern unsigned int D_58FD50;
extern int D_581404;
extern unsigned char D_58145F;
extern void F_3C02C(unsigned short, short, short, short);
extern void F_3C0C8(unsigned short, short, short, short);
extern void F_3BE94(short w, short h, short x, short y, short f);

unsigned char D_27963A = 0;

/* The round timer. */
void F_59970(void)
{
    unsigned short t = (unsigned short)(D_581404 + 0x3F) / 64;
    unsigned short c, b, a;

    c = t / 100;
    if (c == 1)
        b = (t - 100) / 10;
    else
        b = t / 10;
    a = t % 10;
    if ((D_58FD50 & 0x28000) || (b == 0 && a == 0)) {
        D_27963A = 0;
    } else {
        if (D_581404 < 0x40) {
            if (!(D_581404 & 1))
                D_27963A++;
        } else if (D_581404 < 0x80) {
            if (!(D_581404 & 3))
                D_27963A++;
        } else if (D_581404 < 0xC0) {
            if (D_581404 % 6 == 0)
                D_27963A++;
        } else if (D_581404 < 0x100) {
            if (!(D_581404 & 7))
                D_27963A++;
        } else if (D_581404 < 0x140) {
            if (D_581404 % 10 == 0)
                D_27963A++;
        } else if (D_581404 < 0x280) {
            if (D_581404 % 12 == 0)
                D_27963A++;
        } else {
            D_27963A = 0;
        }
    }
    if (!(D_27963A & 1)) {
        if (D_58145F == 0) {
            F_3C02C(b, 0x1C, 3, 0);
            F_3C02C(a, 0x1F, 3, 0);
        } else {
            if (c != 0)
                F_3C0C8(c, 0x1C, 3, 0);
            else
                F_3BE94(2, 4, 0x1C, 3, 0);
            F_3C0C8(b, 0x1E, 3, 0);
            F_3C0C8(a, 0x20, 3, 0);
        }
    } else {
        F_3BE94(6, 4, 0x1C, 3, 0);
    }
}
