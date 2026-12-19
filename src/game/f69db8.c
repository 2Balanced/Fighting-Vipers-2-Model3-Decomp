/* FUNC 0x69DB8 0x210 */
/* RODATA 0xB24D8 */
typedef struct {
    short a, b;
} Obj;

extern signed char D_580B48;
extern signed char D_580B4C[];
extern unsigned short D_580B54[], D_580B5C[];
extern const Obj D_B2230[];
extern int D_58FD54;
extern void F_5648(void), F_56BC(void), F_1FC0(void), F_201C(void), F_213C(void), F_67834(void);
extern void F_679DC(float, float, float);
extern void F_679C0(float);
extern void F_67A08(float, float);
extern void F_678AC(int);
extern void F_2610(float, float, float);
extern void F_81B0(int), F_81F4(int), F_6B3C(int);
extern void F_3C164(short, short, short, short);
extern void F_3BA30(int, int, int, int);

void F_69DB8(void)
{
    char buf[0x100];
    unsigned char i;
    unsigned char hi, lo;

    F_5648();
    F_679DC(0, 0, -1.0f);
    F_679C0(1.0f);
    F_67A08(0, 1.0f);
    F_678AC(3);
    F_67834();
    F_1FC0();
    for (i = 0; i <= D_580B48; i++) {
        F_213C();
        switch (i) {
        case 0:
            F_2610(-1.5f, 1.0f, 0);
            break;
        case 1:
            F_2610(-0.5f, 1.0f, 0);
            break;
        case 2:
            F_2610(0.5f, 1.0f, 0);
            break;
        case 3:
            F_2610(1.5f, 1.0f, 0);
            break;
        }
        F_81B0(D_580B54[i]);
        F_81F4(D_580B5C[i] - 0x8000);
        F_6B3C(D_B2230[D_580B4C[i]].a);
    }
    F_201C();
    F_56BC();
    hi = (D_58FD54 - 0x80) / 64;
    lo = (D_58FD54 - 0x80) % 64;
    F_3C164(hi, 0x30, 0x2C, 0);
    F_3BA30(0x44, 0x36, 0x2C, 0);
    F_3C164(lo, 0x37, 0x2C, 0);
}
