/* FUNC 0x5C760 0x110 */
extern int D_58FD4C, D_58FD80;
extern unsigned char D_120554, D_58142F, D_581453, D_581890, D_581891, D_58FDB7;
extern unsigned short D_237350[];
extern void F_3B498(void), F_5C694(void);
extern void F_3BC18(unsigned short *, short, short, short, short);
extern void F_3BA30(int, int, int, int);

void F_5C760(void)
{
    int t;
    unsigned char n;

    if (!(D_58FD4C & 0xC0000)) {
        F_3B498();
        t = D_58FD80;
        if (t > 0xE0)
            return;
        if (t > 0x80 && t <= 0xE0) {
            if (D_120554 == 0 || D_58FDB7 == 1)
                F_3BC18(D_237350, 8, 0xC, 0x15, 0);
            else
                F_3BA30(0x9D, 8, 0x12, 0);
        } else if (t > 1 && t <= 0x80) {
            if (D_120554 != 0 && D_58FDB7 != 1) {
                if (D_581453 == 0)
                    n = D_581890;
                else
                    n = D_581891;
                if ((unsigned char)(D_58142F - n) > 1)
                    F_5C694();
            }
        }
    }
}
