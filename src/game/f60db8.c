/* FUNC 0x60DB8 0xD4 */
typedef struct {
    char pad[0x30];
    unsigned char c30;   /* 0x30 */
    char pad2[3];
    unsigned char c34;   /* 0x34 */
} S120520;

extern unsigned char D_58FDB3;
extern S120520 D_120520;
extern int D_580A28;

void F_60DB8(void)
{
    D_58FDB3 = (D_58FDB3 + 1) & 3;
    switch (D_58FDB3) {
    case 0:
        if (D_120520.c30)
            D_580A28 = 0x800;
        else if (D_120520.c34)
            D_580A28 = 0x800;
        else
            D_580A28 = 0xA00;
        break;
    case 1:
        if (D_120520.c30)
            D_580A28 = 0xDC0;
        else
            D_580A28 = 0xA00;
        break;
    case 2:
        if (D_120520.c34)
            D_580A28 = 0x800;
        else if (D_120520.c30)
            D_580A28 = 0x800;
        else
            D_580A28 = 0xA00;
        break;
    case 3:
        if (D_120520.c30)
            D_580A28 = 0xDC0;
        else
            D_580A28 = 0xA00;
        break;
    }
}
