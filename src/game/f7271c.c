/* FUNC 0x7271C 0x9C */
extern int D_2750B8, D_5819F8, D_580D9C, D_274634, D_580DA8;
extern unsigned char D_58FDB5, D_58FDB4;
extern int D_4837B8[];
extern void F_5CBB4(void);

void F_7271C(void)
{
    if (D_2750B8 == 0) {
        if (D_5819F8 - D_580D9C > 0xdf) {
            D_274634 = 1;
            D_4837B8[D_58FDB5] = D_580DA8;
            D_58FDB4++;
            F_5CBB4();
        } else {
            D_580DA8++;
        }
    }
}
