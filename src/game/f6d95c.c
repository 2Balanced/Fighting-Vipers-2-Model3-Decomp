/* FUNC 0x6D95C 0xE4 */
/* RODATA 0xB2D30 */
extern void F_3B498(void);
extern void F_3BC18();
extern void draw_text(char *, short *, int, int, int, int);
extern char D_1B4388[], D_1B5ACC[];
extern short D_30EDCC[];
extern unsigned char D_581688, D_58FD9B;
extern int D_580EB4;

void F_6D95C(void)
{
    F_3B498();
    switch (D_581688) {
    case 0:
        F_3BC18(D_1B4388, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO NEXT", D_30EDCC, 0x12, 0x2d, 0, 0);
        break;
    case 1:
        F_3BC18(D_1B5ACC, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO EXIT", D_30EDCC, 0x12, 0x2d, 0, 0);
        break;
    case 2:
    default:
        D_58FD9B = 0;
    }
    if (D_580EB4 & 0x80010104)
        D_581688++;
}
