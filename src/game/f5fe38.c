/* FUNC 0x5FE38 0x34C */
/* RODATA 0xB1644 */
extern int *D_75108, *D_7510C;
extern unsigned short D_58140A;
extern unsigned char D_58FDAA;
extern signed char D_279668[];
extern void F_678AC(int), F_67834(void), F_1FC0(void), F_201C(void), F_213C(void);
extern void F_2610(float, float, float);
extern void F_6B3C(int);
extern signed char F_60184(signed char);

void F_5FE38(void)
{
    unsigned short digit[10] = { 0x122B, 0x123A, 0x1206, 0x1224, 0x126E, 0x127B, 0x124E, 0x125F, 0x1297, 0x12A1 };
    unsigned short face[12] = { 0x12A2, 0x1273, 0x12B8, 0x1226, 0x1260, 0x12BC, 0x12BA, 0x1240, 0x124F, 0, 0x1251, 0x1271 };
    float x[11] = { -2.5f, -2.0f, -1.5f, -1.0f, -0.5f, 0.0f, 0.5f, 1.0f, 1.5f, 2.0f, 2.5f };
    unsigned int t;
    unsigned short hi, lo;

    if ((*D_75108 | *D_7510C) & 1) {
        F_678AC(3);
        F_67834();
        F_1FC0();
        t = D_58140A >> 6;
        hi = t / 10;
        F_213C();
        F_2610(-2.0f, 2.25f, -3.0f);
        F_6B3C(digit[hi]);
        lo = t % 10;
        F_2610(0.35f, 0, 0);
        F_6B3C(digit[lo]);
        F_213C();
        F_2610(0, -1.0f, -4.0f);
        F_6B3C(0x127D);
        if ((D_58FDAA & 1) && D_279668[0] <= 10) {
            F_213C();
            F_2610(x[D_279668[0]], -1.0f, -4.0f);
            F_6B3C(face[F_60184(D_279668[0])]);
            F_6B3C(0x12C7);
            F_6B3C(0x127F);
        }
        if ((D_58FDAA & 2) && D_279668[1] <= 10) {
            F_213C();
            F_2610(x[D_279668[1]], -1.0f, -4.0f);
            F_6B3C(face[F_60184(D_279668[1])]);
            F_6B3C(0x12C8);
            F_6B3C(0x1280);
        }
        if ((D_58FDAA & 1) && (D_58FDAA & 2) && D_279668[0] == D_279668[1] && D_279668[0] <= 10) {
            F_213C();
            F_2610(x[D_279668[0]], -1.0f, -4.0f);
            F_6B3C(0x1281);
        }
        F_201C();
    }
}
