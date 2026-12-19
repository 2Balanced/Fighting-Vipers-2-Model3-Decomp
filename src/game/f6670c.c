/* FUNC 0x6670C 0x4B0 */
/* RODATA 0xB1E98 */
typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
} Obj;

extern Obj *D_7515C;
extern float D_580D5C;
extern unsigned char D_581456, D_58145A, D_58FD98;
extern unsigned short D_5818CC;
extern int D_483274, D_4832A4, D_4832B4, D_4832E4;
extern int D_581950, D_58FD50, D_591D14;
extern void F_1FC0(void), F_201C(void), F_213C(void), F_5648(void), F_56BC(void);
extern void F_2610(float, float, float);
extern void F_679C0(float), F_67A08(float, float), F_679DC(float, float, float);
extern void F_67834(void);
extern void F_6B3C(int);
extern void F_81F4(short);

void F_6670C(void)
{
    F_1FC0();
    if (D_58FD98 == 7 && (D_58FD50 & 0x3800000) && D_581456 == 1) {
        D_5818CC = 0;
        D_580D5C = D_58145A == 3 ? 0.0f : 1.0f;
    } else {
        D_580D5C += 0.015625f;
        if (D_580D5C >= 1.0) {
            D_580D5C = 1.0f;
            if (!(D_591D14 & 0x4000000) && D_581950 == 0)
                D_5818CC += 0x20;
        }
    }
    F_213C();
    if (D_483274 == 0) {
        F_5648();
        F_679DC(-0.3471f, -0.3863f, -0.8546f);
        F_679C0(D_580D5C);
        F_67A08(0, 1.0f);
        F_67834();
        F_1FC0();
        F_2610(0, -0.75f, -17.0f);
        F_81F4(D_5818CC - 0x2000);
        if (!(D_581950 & 1) && D_7515C->bE2 != 3)
            F_6B3C(0x826);
        F_56BC();
        F_6B3C(0x82C);
        F_201C();
    }
    if (D_4832A4 == 0) {
        F_5648();
        if (D_7515C->bE2 != 3) {
            F_679DC(-0.854f, -0.3863f, -0.3484f);
            F_679C0(1.0f);
            F_67A08(0.6f, 1.0f);
            F_67834();
        }
        F_1FC0();
        F_2610(-17.0f, -0.75f, 0);
        F_81F4(D_5818CC + 0x6000);
        if (!(D_581950 & 8) && D_7515C->bE2 != 3)
            F_6B3C(0x828);
        F_56BC();
        F_81F4(0x4000);
        F_6B3C(0x82C);
        F_201C();
    }
    if (D_4832E4 == 0) {
        F_5648();
        if (D_7515C->bE2 != 3) {
            F_679DC(0.3471f, -0.3863f, 0.8546f);
            F_679C0(1.0f);
            F_67A08(0, 1.0f);
            F_67834();
        }
        F_1FC0();
        F_2610(0, -0.75f, 17.0f);
        F_81F4(D_5818CC - 0x6000);
        if (!(D_581950 & 4) && D_7515C->bE2 != 3)
            F_6B3C(0x82A);
        F_56BC();
        F_81F4(0x4000);
        F_6B3C(0x82C);
        F_201C();
    }
    if (D_4832B4 == 0) {
        F_5648();
        if (D_7515C->bE2 != 3) {
            F_679DC(0.836f, -0.4311f, -0.3395f);
            F_679C0(1.0f);
            F_67A08(0, 1.0f);
            F_67834();
        }
        F_1FC0();
        F_2610(17.0f, -0.75f, 0);
        F_81F4(D_5818CC - 0x6000);
        if (!(D_581950 & 2) && D_7515C->bE2 != 3)
            F_6B3C(0x82B);
        F_56BC();
        F_6B3C(0x82C);
        F_201C();
    }
    F_201C();
}
