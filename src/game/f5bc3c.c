/* FUNC 0x5BC3C 0x414 */
/* RODATA 0xB108C */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8, bB9;        /* 0xB8 */
} Player;

extern Player *D_7511C, *D_75120;
extern unsigned char D_4836E4[];
extern unsigned char D_58145A, D_58145C, D_58FD9F;
extern void F_3B498(void);
extern void F_3BA30(int, int, int, int);
extern void F_3BF60(short, short, short, short, short);

void F_5BC3C(void)
{
    unsigned short a[17] = {
        0x0, 0x80, 0x77, 0x7B, 0x79, 0x78, 0x75, 0x7A,
        0x7D, 0x76, 0x7E, 0x7F, 0x7C, 0x0, 0x0, 0x0,
        0x0
    };
    unsigned short b[16] = {
        0x86, 0x81, 0x8D, 0x8F, 0x8E, 0x88, 0x87, 0x8C,
        0x8A, 0x82, 0x83, 0x85, 0x89, 0x89, 0x84, 0x82
    };
    unsigned short c[2][16] = {
        { 0xBE, 0xC0, 0xC3, 0xC4, 0xC6, 0xC8, 0xCA, 0xCC,
          0xCE, 0xCE, 0xD0, 0xD2, 0xD4, 0xD4, 0xD6, 0xCE },
        { 0xBF, 0xC1, 0xC2, 0xC5, 0xC7, 0xC9, 0xCB, 0xCD,
          0xCF, 0xCE, 0xD1, 0xD3, 0xD5, 0xD5, 0xD7, 0xCE }
    };
    Player *p;

    F_3B498();
    if (D_58145A != 3) {
        F_3BA30(a[D_58FD9F], 0, 4, 0);
        F_3BA30(0x8B, 0, 0x28, 0);
        if (D_58145A == 1)
            p = D_75120;
        else
            p = D_7511C;
        F_3BA30(b[p->bB8], 0x20, 0x28, 0);
        switch (D_58145C) {
        case 0:
            break;
        case 1:
            F_3BA30(0xAA, 0x5, 0x28, 0);
            break;
        case 2:
            F_3BA30(0xAB, 0x5, 0x28, 0);
            break;
        case 3:
            if (D_4836E4[3] == 0)
                F_3BA30(0xAC, 0x5, 0x28, 0);
            else
                F_3BA30(0xAD, 0x5, 0x28, 0);
            break;
        case 4:
            if (D_4836E4[4] == 0)
                F_3BA30(0xAE, 0x5, 0x28, 0);
            else
                F_3BA30(0xAF, 0x5, 0x28, 0);
            break;
        case 5:
            if (D_4836E4[4] == 0)
                F_3BA30(0xB2, 0x5, 0x28, 0);
            else
                F_3BA30(0xB3, 0x5, 0x28, 0);
            break;
        case 6:
            if (D_4836E4[4] == 0)
                F_3BA30(0xB0, 0x5, 0x28, 0);
            else
                F_3BA30(0xB1, 0x5, 0x28, 0);
            if (D_4836E4[6] == 0)
                F_3BA30(0xB4, 0x14, 0x28, 0);
            else
                F_3BA30(0xB5, 0x14, 0x28, 0);
            break;
        case 7:
            if (D_4836E4[4] == 0)
                F_3BA30(0xB0, 0x5, 0x28, 0);
            else
                F_3BA30(0xB1, 0x5, 0x28, 0);
            if (D_4836E4[6] == 0)
                F_3BA30(0xB6, 0x14, 0x28, 0);
            else if (D_4836E4[7] == 0)
                F_3BA30(0xB7, 0x14, 0x28, 0);
            else
                F_3BA30(0xB8, 0x14, 0x28, 0);
            break;
        case 8:
            if (D_4836E4[4] == 0)
                F_3BA30(0xB0, 0x5, 0x28, 0);
            else
                F_3BA30(0xB1, 0x5, 0x28, 0);
            F_3BA30(0xB9, 0x14, 0x28, 0);
            break;
        case 9:
            if (D_4836E4[4] == 0)
                F_3BA30(0xB0, 0x5, 0x28, 0);
            else
                F_3BA30(0xB1, 0x5, 0x28, 0);
            if (D_4836E4[6] == 0)
                F_3BA30(0xBA, 0x14, 0x28, 0);
            else if (D_4836E4[7] == 0)
                F_3BA30(0xBB, 0x14, 0x28, 0);
            else if (D_4836E4[8] == 0)
                F_3BA30(0xBC, 0x14, 0x28, 0);
            else
                F_3BA30(0xBD, 0x14, 0x28, 0);
            break;
        }
        F_3BF60(0x40, 4, 0, 0, 0);
        F_3BF60(0x40, 5, 0, 0x2C, 0);
    } else {
        p = D_7511C;
        F_3BA30(c[p->bB9][p->bB8], 1, 1, 0);
        p = D_75120;
        F_3BA30(c[p->bB9][p->bB8], 0x21, 0x27, 0);
    }
}
