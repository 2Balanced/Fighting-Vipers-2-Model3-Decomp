/* FUNC 0x5B800 0x28C */
/* DATA 0x279657 */
typedef struct Player Player;

extern Player *D_7511C, *D_75120;
extern unsigned char D_58FD98, D_58FD99, D_58FDB3, D_58FDA3, D_279655;
extern int D_58FD5C, D_274634;
extern void F_5E684(void), F_3DA94(void), F_3DC8C(void), F_3CFC0(void), F_3CC14(void), F_5CC4C(void);
extern void F_3C7DC(void), F_3D1EC(Player *, Player *), F_596A8(void), F_5B7A0(void), F_3D304(void);
extern void F_3D3DC(void), F_5D2A0(void), F_5C870(void), F_5B6E4(void), F_5E59C(void), F_5E4AC(void);
extern void F_3D8D8(void), F_5EBBC(void), F_3D7D4(void), F_3D744(void), F_5EB2C(void);

unsigned char D_279657 = 0;

void F_5B800(void)
{
    Player *a = D_7511C;
    Player *b = D_75120;

    switch (D_58FD98) {
    case 3:
        if (D_58FD99 == 0xA) {
            if (D_58FDB3 == 2)
                F_5E684();
        } else if (D_58FD99 == 0xB) {
            F_3DA94();
            D_274634 = 0;
        } else if (D_58FD99 == 9) {
            F_3DC8C();
            D_274634 = 0;
        } else {
            F_3CFC0();
            D_274634 = 0;
        }
        break;
    case 5:
        F_3CC14();
        D_274634 = 0;
        break;
    case 7:
        if (D_58FD5C & 0x4000)
            F_5CC4C();
        switch (D_58FD99) {
        case 2:
            F_3C7DC();
            F_3D1EC(a, b);
            D_274634 = 0;
            break;
        case 4:
            F_596A8();
            F_5B7A0();
            break;
        case 14:
            switch (D_58FDA3) {
            case 3:
                F_3D304();
                D_274634 = 0;
                break;
            case 6:
                F_3D3DC();
                D_274634 = 0;
                break;
            }
        case 9:
        case 10:
        case 11:
        case 12:
            F_5D2A0();
            F_5C870();
            F_5B6E4();
            break;
        }
        break;
    case 12:
        F_5E59C();
        break;
    case 13:
        F_5E4AC();
        break;
    case 15:
        if (D_279657 == 0) {
            F_3D8D8();
            D_279657 = 1;
        } else {
            F_5EBBC();
        }
        break;
    case 9:
        if (D_279655 == 0) {
            F_3D7D4();
            D_279655 = 1;
        } else {
            F_5EB2C();
        }
        break;
    case 23:
        F_3D744();
        D_274634 = 0;
        break;
    case 19:
        if (D_279655 == 0) {
            F_3D744();
            D_279655 = 1;
        } else {
            F_5EB2C();
        }
        break;
    }
}
