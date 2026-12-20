/* FUNC 0x33E68 0x384 */
typedef int Rec[82];               /* 0x148 */

extern const Rec D_92D8C, D_92ED4[], D_9516C[];
extern const Rec D_97694, D_977DC, D_97924[], D_99D04[], D_9BF9C[], D_9E37C[];
extern int D_300144[];
extern int D_580CA4, D_580C34, D_580C58;
extern void jtag_scan();
extern void jtag_test_pattern(int *, const int *, int *, int, int, int, int, int, int *, const int *,
                              const int *, unsigned char);
extern void jtag_reset(void), real3d_reset(void);

/* Sends the test patterns of boundary_scan.c through the chips and collects the errors. */
void jtag_self_test(void)
{
    int buf[82];
    int res[2];
    unsigned int i;

    res[0] = res[1] = 0;
    D_580C34 = 0;
    D_580C58 = 1;
    if ((D_580CA4 & 0xF00) != 0x500) {
        jtag_scan(buf, D_92ED4[0], D_300144, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 28; i++)
            jtag_test_pattern(buf, D_92ED4[i], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9516C[i], D_92D8C, 0);
        jtag_test_pattern(buf, D_92ED4[i - 1], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9516C[i], D_92D8C, 0);
    } else {
        jtag_scan(buf, D_97924[0], D_300144, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 28; i++)
            jtag_test_pattern(buf, D_97924[i], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9BF9C[i], D_97694, 0);
        jtag_test_pattern(buf, D_97924[i - 1], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9BF9C[i], D_97694, 0);
        jtag_scan(buf, D_99D04[0], D_300144, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 24; i++)
            jtag_test_pattern(buf, D_99D04[i], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9E37C[i], D_977DC, 0);
        jtag_test_pattern(buf, D_99D04[i - 1], D_300144, 0xA2C, 0, 0, 0, 0x4D, res, D_9E37C[i], D_977DC, 0);
    }
    jtag_reset();
    real3d_reset();
}
