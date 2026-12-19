/* FUNC 0x66068 0x3E8 */
/* RODATA 0xB1E38 */
typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
} Obj;

extern Obj *D_7515C;
extern unsigned char D_2797A8;
extern int D_581738, D_581950;
extern void F_1FC0(void), F_201C(void), F_5648(void), F_56BC(void);
extern void F_2610(float, float, float), F_2638(float, float, float);
extern void F_81F4(short);
extern void F_6B3C(int);
extern void F_679C0(float), F_67A08(float, float);

void F_66068(void)
{
    float lx, ly, lz;

    F_5648();
    F_679C0(1.0f);
    F_67A08(1.0f, 1.0f);
    lx = 0.4697f;
    ly = -0.4839f;
    lz = 0.7205f;
    if (D_2797A8 | (D_581738 & 0x20000000)) {
        if (D_581950 & 1) {
            F_1FC0();
            F_2638(-12.0f, 2.5f, 9.0f);
            F_81F4(0x71C7);
            F_6B3C(0x706);
            F_2610(0, 0, -6.4f);
            F_6B3C(0x701);
            F_201C();
        } else {
            F_6B3C(0x6BE);
        }
        if (D_581950 & 2) {
            F_1FC0();
            F_2638(-3.4f, 2.5f, 10.7f);
            F_81F4(0x6000);
            F_6B3C(0x706);
            F_2610(0, 0, -6.4f);
            F_6B3C(0x701);
            F_201C();
        } else if (D_7515C->bE2 != 3) {
            F_6B3C(0x6BF);
        }
        if (D_581950 & 4) {
            F_1FC0();
            F_2638(5.0f, 2.5f, 14.1f);
            F_81F4(0x4E38);
            F_6B3C(0x706);
            F_2610(0, 0, -6.4f);
            F_6B3C(0x701);
            F_201C();
        } else if (D_7515C->bE2 != 3) {
            F_6B3C(0x6BC);
        }
    }
    lx = 0.011f;
    ly = -0.4512f;
    lz = -0.8923f;
    if (D_581950 & 8) {
        F_1FC0();
        F_2638(18.4f, 2.5f, -8.5f);
        F_81F4(0xC000);
        F_6B3C(0x706);
        F_2610(0, 0, -6.4f);
        F_6B3C(0x701);
        F_201C();
    } else if (D_7515C->bE2 != 3) {
        F_6B3C(0x6BD);
    }
    if (D_581950 & 0x10) {
        F_1FC0();
        F_2638(35.9f, 2.5f, -8.5f);
        F_81F4(0xC000);
        F_6B3C(0x706);
        F_2610(0, 0, -6.4f);
        F_6B3C(0x701);
        F_201C();
    } else if (D_7515C->bE2 != 3) {
        F_6B3C(0x6C0);
    }
    if (D_581950 & 0x20) {
        F_1FC0();
        F_2638(53.4f, 2.5f, -8.5f);
        F_81F4(0xC000);
        F_6B3C(0x706);
        F_2610(0, 0, -6.4f);
        F_6B3C(0x701);
        F_201C();
    } else if (D_7515C->bE2 != 3) {
        F_6B3C(0x6C1);
    }
    F_56BC();
}
