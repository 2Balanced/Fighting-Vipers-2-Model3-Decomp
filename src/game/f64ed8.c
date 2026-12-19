/* FUNC 0x64ED8 0x28C */
/* RODATA 0xB1D00 */
extern const short D_B1ADA[][4];
extern const unsigned char D_B1CA8[];
extern const int D_B1C20[], D_B1C5C[], D_B1C84[];
extern unsigned char D_58FD9F, D_2797A8;
extern int D_581738;
extern float D_580D58;
extern void F_1FC0(void), F_201C(void), F_213C(void);
extern void F_827C(float), F_82CC(float), F_81F4(short);
extern void F_2610(float, float, float);
extern void F_6B3C(int);

void F_64ED8(void)
{
    short ang[3] = { 0x4000, 0x8000, 0xC000 };
    unsigned int i;

    if (D_B1ADA[D_58FD9F][0] < 0)
        return;
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if (D_2797A8 == 0) {
        for (i = 0; i < 4; i++) {
            if ((D_581738 & D_B1C20[i]) && !(D_581738 & D_B1C5C[i]))
                F_6B3C(D_B1ADA[D_58FD9F][i]);
            F_81F4(0x4000);
        }
    } else if (D_B1CA8[D_58FD9F] == 0) {
        for (i = 0; i < 4; i++) {
            if (!(D_581738 & D_B1C5C[i]))
                F_6B3C(D_B1ADA[D_58FD9F][i]);
            F_81F4(0x4000);
        }
    } else {
        for (i = 0; i < 4; i++) {
            if (!(D_581738 & D_B1C5C[i])) {
                if (D_581738 & D_B1C84[i]) {
                    F_2610(0, 0, -6.0f);
                    F_81F4(0x8000);
                    F_2610(0, 0, 6.0f);
                    F_6B3C(D_B1ADA[D_58FD9F][i]);
                } else {
                    F_6B3C(D_B1ADA[D_58FD9F][i]);
                }
            }
            F_213C();
            F_827C(D_580D58);
            F_82CC(D_580D58);
            F_81F4(ang[i]);
        }
    }
    F_201C();
}
