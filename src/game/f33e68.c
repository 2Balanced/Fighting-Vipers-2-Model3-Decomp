/* FUNC 0x33E68 0x384 */
typedef int Rec[82];               /* 0x148 */

extern const Rec jtag_answer_mask, jtag_patterns[], jtag_answers[];
extern const Rec jtag_answer_mask_a, jtag_answer_mask_b, jtag_patterns_a[], jtag_patterns_b[],
    jtag_answers_a[], jtag_answers_b[];
extern int jtag_mask_all[];
extern int chip_revisions, scan_error_count, scan_pattern_no;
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
    scan_error_count = 0;
    scan_pattern_no = 1;
    if ((chip_revisions & 0xF00) != 0x500) {
        jtag_scan(buf, jtag_patterns[0], jtag_mask_all, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 28; i++)
            jtag_test_pattern(buf, jtag_patterns[i], jtag_mask_all, 0xA2C, 0, 0, 0, 0x4D, res,
                              jtag_answers[i], jtag_answer_mask,
                              0);
        jtag_test_pattern(buf, jtag_patterns[i - 1], jtag_mask_all, 0xA2C, 0, 0, 0, 0x4D, res,
                          jtag_answers[i], jtag_answer_mask,
                          0);
    } else {
        jtag_scan(buf, jtag_patterns_a[0], jtag_mask_all, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 28; i++)
            jtag_test_pattern(buf, jtag_patterns_a[i], jtag_mask_all, 0xA2C, 0, 0, 0, 0x4D, res,
                              jtag_answers_a[i], jtag_answer_mask_a,
                              0);
        jtag_test_pattern(buf, jtag_patterns_a[i - 1], jtag_mask_all, 0xA2C, 0, 0, 0, 0x4D, res,
                          jtag_answers_a[i], jtag_answer_mask_a,
                          0);
        jtag_scan(buf, jtag_patterns_b[0], jtag_mask_all, 0xA2C, 0x108, 0x42810A22, 0x5021444, 0x4D, res);
        for (i = 1; i < 24; i++)
            jtag_test_pattern(buf, jtag_patterns_b[i], jtag_mask_all, 0xA2C, 0, 0, 0, 0x4D, res,
                              jtag_answers_b[i], jtag_answer_mask_b,
                              0);
        jtag_test_pattern(buf, jtag_patterns_b[i - 1], jtag_mask_all, 0xA2C, 0, 0, 0, 0x4D, res,
                          jtag_answers_b[i], jtag_answer_mask_b,
                          0);
    }
    jtag_reset();
    real3d_reset();
}
