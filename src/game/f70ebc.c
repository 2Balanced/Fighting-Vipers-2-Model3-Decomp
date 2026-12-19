/* FUNC 0x70EBC 0xE4 */
typedef struct {
    char pad0[0x3C];
    unsigned char b3C;             /* 0x3C */
    unsigned char b3D;             /* 0x3D */
} S11F024;

extern S11F024 D_11F024;
extern unsigned char D_48371A[16];
extern unsigned int D_580E28;

void F_70EBC(unsigned char a)
{
    unsigned char *p = D_48371A;
    int i;

    for (i = 0; i <= 15; i++, p++) {
        switch (i) {
        case 9:
        case 12:
        case 15:
            *p = 1;
            break;
        case 14:
            if ((a == 1 || D_11F024.b3D != 0) && !(D_580E28 & 3))
                *p = 0;
            else
                *p = 1;
            break;
        case 13:
            if (a == 0 && D_11F024.b3C != 0 && !(D_580E28 & 7))
                *p = 0;
            else
                *p = 1;
            break;
        default:
            *p = 0;
            break;
        }
    }
}
