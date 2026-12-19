/* FUNC 0x33E68 0x384 */
typedef int Rec[82];               /* 0x148 */

extern const Rec D_92D8C, D_92ED4[], D_9516C[];
extern const Rec D_97694, D_977DC, D_97924[], D_99D04[], D_9BF9C[], D_9E37C[];
extern int D_300144[];
extern int D_580CA4, D_580C34, D_580C58;
extern void F_335A0();
extern void F_33C68(int *, const int *, int *, int, int, int, int, int, int *, const int *, const int *, unsigned char);
extern void F_33B04(void), F_32448(void);

void F_33E68(void)
{
    int buf[82];
    int res[2];
    unsigned int i;

    res[0] = res[1] = 0;
    D_580C34 = 0;
    D_580C58 = 1;
    if ((D_580CA4 & 0xF00) != 0x500) {
        F_335A0(buf, D_92ED4[0], D_300144, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 28; i++)
            F_33C68(buf, D_92ED4[i], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9516C[i], D_92D8C, 0);
        F_33C68(buf, D_92ED4[i - 1], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9516C[i], D_92D8C, 0);
    } else {
        F_335A0(buf, D_97924[0], D_300144, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 28; i++)
            F_33C68(buf, D_97924[i], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9BF9C[i], D_97694, 0);
        F_33C68(buf, D_97924[i - 1], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9BF9C[i], D_97694, 0);
        F_335A0(buf, D_99D04[0], D_300144, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 24; i++)
            F_33C68(buf, D_99D04[i], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9E37C[i], D_977DC, 0);
        F_33C68(buf, D_99D04[i - 1], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9E37C[i], D_977DC, 0);
    }
    F_33B04();
    F_32448();
}
