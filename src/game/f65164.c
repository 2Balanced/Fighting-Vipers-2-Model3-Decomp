/* FUNC 0x65164 0x258 */
/* RODATA 0xB1D0C */
extern unsigned char D_2797A8;
extern int D_581738;
extern float D_580D58;
extern const int D_B1C20[], D_B1C5C[], D_B1C84[];
extern void F_1FC0(void), F_201C(void), F_213C(void);
extern void F_827C(float), F_82CC(float), F_81F4(short);
extern void F_2610(float, float, float);
extern void F_6560C(unsigned char i);
extern void F_6B3C(int);

void F_65164(void)
{
    float pts[9][3] = {
        { -4.0f, 2.7f, -6.0f }, { -4.0f, 1.7f, -6.0f }, { -4.0f, 0.7f, -6.0f },
        { 0.0f, 2.7f, -6.0f }, { 0.0f, 1.7f, -6.0f }, { 0.0f, 0.7f, -6.0f },
        { 4.0f, 2.7f, -6.0f }, { 4.0f, 1.7f, -6.0f }, { 4.0f, 0.7f, -6.0f },
    };
    short ang[4] = { 0, 0x4000, 0x8000, 0xC000 };
    unsigned char i, j;

    F_1FC0();
    if (D_2797A8 == 0) {
        for (i = 0; i < 4; i++) {
            if ((D_581738 & D_B1C20[i]) && !(D_581738 & D_B1C5C[i])) {
                for (j = 0; j < 9; j++) {
                    F_213C();
                    F_827C(D_580D58);
                    F_82CC(D_580D58);
                    F_81F4(ang[i]);
                    F_2610(pts[j][0], pts[j][1], pts[j][2]);
                    F_6560C(i);
                    F_6B3C(0x643);
                }
            }
        }
    } else {
        for (i = 0; i < 4; i++) {
            if (!(D_581738 & D_B1C5C[i])) {
                for (j = 0; j < 9; j++) {
                    F_213C();
                    F_827C(D_580D58);
                    F_82CC(D_580D58);
                    F_81F4(ang[i]);
                    if (D_581738 & D_B1C84[i]) {
                        F_2610(0, 0, -12.0f);
                        F_81F4(0x8000);
                    }
                    F_2610(pts[j][0], pts[j][1], pts[j][2]);
                    F_6560C(i);
                    F_6B3C(0x643);
                }
            }
        }
    }
    F_201C();
}
