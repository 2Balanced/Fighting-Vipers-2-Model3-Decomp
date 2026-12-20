/* FUNC 0x55D5C 0x13C */
/* DATA 0x2750D0 */
extern unsigned char D_58FDBB;
extern int D_2750E0, D_2750BC, D_2750E4, D_2750D4;
extern int frame_time_us(void);
extern void F_55E98(void);

int D_2750D0 = 0;

void F_55D5C(void)
{
    if (D_58FDBB != 0) {
        frame_time_us();
        D_2750E0++;
        D_2750D0 = 0;
        F_55E98();
        if (D_2750BC == 0) {
            D_2750D0 = 1;
            while (D_2750E4 == 0 && frame_time_us() <= 0x40C7) {
                F_55E98();
                if (D_2750BC != 0) {
                    if (D_2750D4 < D_2750D0)
                        D_2750D4 = D_2750D0;
                    return;
                }
                D_2750D0++;
            }
            if (D_2750D4 < D_2750D0)
                D_2750D4 = D_2750D0;
            if (D_2750E4 == 1)
                D_2750E0--;
        }
    } else {
        F_55E98();
        F_55E98();
        F_55E98();
    }
}
