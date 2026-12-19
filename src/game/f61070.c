/* FUNC 0x61070 0x1F4 */
extern unsigned char D_580A21;
extern unsigned short D_252C34[];
extern void F_3B498(void), F_60F40(void);
extern void F_3BA30(int, int, int, int);
extern void F_3BC18();
extern void F_61438(int), F_616C8(int), F_619CC(int), F_61C70(int);

void F_61070(void)
{
    F_3B498();
    F_60F40();
    switch (D_580A21) {
    case 0:
        break;
    case 1:
        F_3BA30(0xA3, 0xC, 0, 0);
        F_61438(0);
        break;
    case 2:
        F_3BA30(0xA3, 0xC, 0, 0);
        F_61438(1);
        break;
    case 3:
        F_3BA30(0xA2, 0xC, 0, 0);
        F_616C8(0);
        break;
    case 4:
        F_3BA30(0xA2, 0xC, 0, 0);
        F_616C8(1);
        break;
    case 5:
        F_3BA30(0xA2, 0xC, 0, 0);
        F_616C8(2);
        break;
    case 9:
        F_3BA30(0xA4, 0xC, 0, 0);
        F_619CC(0);
        break;
    case 10:
        F_3BA30(0xA4, 0xC, 0, 0);
        F_619CC(1);
        break;
    case 11:
        F_3BA30(0xA4, 0xC, 0, 0);
        F_619CC(2);
        break;
    case 6:
        F_3BC18(D_252C34, 0x13, 0xC, 0);
        F_61C70(0);
        break;
    case 7:
        F_3BC18(D_252C34, 0x13, 0xC, 0);
        F_61C70(1);
        break;
    case 8:
        F_3BC18(D_252C34, 0x13, 0xC, 0);
        F_61C70(2);
        break;
    }
}
