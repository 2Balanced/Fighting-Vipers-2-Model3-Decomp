/* FUNC 0x71300 0x3FC */
/* RODATA 0xB4190 */
typedef struct Player {
    char pad0[0x44];
    struct Player *p44;            /* 0x44 */
    char pad48[0x66 - 0x48];
    short s66, s68;                /* 0x66 */
    char pad6A[0xB8 - 0x6A];
    unsigned char bB8;             /* 0xB8 */
} Player;

typedef struct {
    char pad0[0xC];
    int wC;                        /* 0xC */
} Stage;

register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern Stage *D_8D118[], **D_58FD90;
extern const unsigned char D_B4100[][4][2];
extern unsigned char D_12054C, D_12054D, D_4836E4[], D_48371A[], D_580F00, D_581452, D_58145A, D_58145D, D_58145E, D_58145F, D_58FD9F, D_58FDB8;
extern signed char D_58145C;
extern int D_581404, D_58142C, D_581434, D_58FD94;
extern void F_716FC(void), F_7126C(void), F_712AC(void);
extern void F_44138(unsigned char);
extern signed char F_70FA0(unsigned char);

void F_71300(void)
{
    unsigned char n = 0xFF, m;
    signed char c;
    float d, max;

    c = D_58145C;
    if (D_58145F != 0) {
        F_716FC();
        return;
    }
    if (D_580F00 & 0x80) {
        if (c < 1 || c > 9) {
            for (;;)
                ;
        }
    }
    switch (D_58145A) {
    case 3:
        D_581434++;
        D_58142C = D_12054D;
        F_7126C();
        n = D_58FD9F;
        break;
    case 1:
    case 2:
        if (D_58145A == 1) {
            max = D_7511C->s68;
            d = (float)D_7511C->s66 - (float)D_75120->s66;
        } else {
            max = D_75120->s68;
            d = (float)D_75120->s66 - (float)D_7511C->s66;
        }
        switch (c) {
        case 3:
        case 6:
            if (d > max * 0.5 || D_581452 == 3)
                D_58145D = 1;
            else
                D_58145D = 0;
            break;
        case 7:
            if (D_58145D == 1 && (d > max * 0.5 || D_581452 == 3))
                D_58145D = 1;
            else
                D_58145D = 0;
            break;
        case 8:
            if (D_58145D == 1 && (d > max * 0.5 || D_581452 == 3) && D_581404 < D_58142C * 0x2BC0 && D_58FDB8 == 0) {
                D_58145D = 1;
            } else {
                D_58145C = ++c;
                D_58145D = 0;
            }
            break;
        case 4:
            break;
        case 1:
        case 2:
        case 5:
        case 9:
        default:
            D_58145D = 0;
            break;
        }
        D_4836E4[c] = D_58145D;
        n = D_B4100[c - 1][D_58145D][0];
        m = D_B4100[c - 1][D_58145D][1];
        D_58142C = D_12054C;
        if (D_58145E != 0 && c != 9 && c != 8)
            m = F_70FA0(1);
        else
            D_48371A[m] = 1;
        g2 = D_7511C;
        if (D_58145A != 2)
            g2 = g2->p44;
        g2->bB8 = m;
        F_712AC();
        if (D_58145A == 1)
            F_44138(1);
        else
            F_44138(0);
        break;
    case 0:
        break;
    default:
        if (D_580F00 & 0x80) {
            for (;;)
                ;
        }
        break;
    }
    D_58FD9F = n;
    D_58FD90 = &D_8D118[D_58FD9F];
    D_58FD94 = D_8D118[D_58FD9F]->wC;
}
