/* FUNC 0x36750 0xAC8 */
/* RODATA 0xA0CD4 */
/* DATA 0x2742C0 */

/* Test mode: the video memory */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips, jtag_mask_none[], jtag_mask_all[];
extern char *video_chips_text;

extern int next_test_value(char *, char *);
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern int jtag_scan_compare();
extern void old_number_text(char *, unsigned int);
extern void str_append(char *, char *);
extern void str_copy(char *, int);
extern void show_error(int, char *, char **);
extern char *strcpy(char *, const char *);

/* The menu for the video memory, ended by 0. */
char *video_memory_items[] = {"Quick Test (walk 1's/0's)", "Full Test", 0};

/* The test of the video memory. */
void test_video_memory(int *m, int mode)
{
    int out[4], in[4];
    char num[16];
    char text[0x80];
    char *msg[2];
    char *title, *test;
    unsigned int a;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    in[1] = 0;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = next_test_value("Video Mem Test Menu", video_memory_items);
        if (k != 0)
            break;
        title = "VM Quick Test";
        jtag_mode_word(0x77, 0x10000, m);
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a | 0x200000;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
            in[0] = a;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
        }
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
            in[0] = a;
            r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m, in,
                                  "EARTH VM-DRAM B0");
            if (r == 1) {
                test = "Walk 1's-DRAM B0";
                break;
            }
        }
        if (r != 1) {
            for (a = 1; a <= 0x7FFFF; a <<= 1) {
                in[0] = a | 0x300000;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                in[0] = a;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
            }
            for (a = 1; a <= 0x7FFFF; a <<= 1) {
                in[0] = a | 0x100000;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                in[0] = a;
                r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m, in,
                                      "EARTH VM-DRAM B1");
                if (r == 1) {
                    test = "Walk 1's-DRAM B1";
                    break;
                }
            }
            if (r != 1) {
                for (a = 1; a <= 0x3F; a <<= 1) {
                    in[0] = a | 0x600000;
                    jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                    in[0] = a;
                    jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
                }
                for (a = 1; a <= 0x3F; a <<= 1) {
                    in[0] = a | 0x400000;
                    jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                    in[0] = a;
                    r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m,
                                          in,
                                          "EARTH VM-SRAM LSBs");
                    if (r == 1) {
                        test = "Walk 1's-SRAM LSBs";
                        break;
                    }
                }
                if (r != 1) {
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = a | 0x600200;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                        in[0] = a;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
                    }
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = a | 0x400200;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                        in[0] = a;
                        r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0, 0xD, 5,
                                              m, in,
                                              "EARTH VM-SRAM MSBs");
                        if (r == 1) {
                            test = "Walk 1's-SRAM MSBs";
                            break;
                        }
                    }
                    if (r != 1) {
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = (~a & 0x7FFFF) | 0x200000;
                            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                            in[0] = ~a & 0x7FFFF;
                            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
                        }
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = ~a & 0x7FFFF;
                            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                            in[0] = ~a & 0x7FFFF;
                            r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0, 0xD,
                                                  5, m, in,
                                                  "EARTH VM-DRAM B0");
                            if (r == 1) {
                                test = "Walk 0's-DRAM B0";
                                break;
                            }
                        }
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = (~a & 0x7FFFF) | 0x300000;
                            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                            in[0] = (~a & 0x7FFFF) | 0x100000;
                            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
                        }
                        for (a = 1; a <= 0x7FFFF; a <<= 1) {
                            in[0] = (~a & 0x7FFFF) | 0x100000;
                            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                            r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0, 0xD,
                                                  5, m, in,
                                                  "EARTH VM-DRAM B1");
                            if (r == 1) {
                                test = "Walk 0's-DRAM B1";
                                break;
                            }
                        }
                        if (r != 1) {
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x600000;
                                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                                in[0] = (~a & 0x3F) | 0x400000;
                                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
                            }
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x400000;
                                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                                r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0,
                                                      0xD, 5, m, in,
                                                      "EARTH VM-SRAM LSBs");
                                if (r == 1) {
                                    test = "Walk 0's-SRAM LSBs";
                                    break;
                                }
                            }
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x600200;
                                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                                in[0] = (~a & 0x3F) | 0x400200;
                                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x30, 0, 0, 0xD, 5, m);
                            }
                            for (a = 1; a <= 0x3F; a <<= 1) {
                                in[0] = (~a & 0x3F) | 0x400200;
                                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x17, 0, 0, 0xC, 5, m);
                                r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x30, 0, 0,
                                                      0xD, 5, m, in,
                                                      "EARTH VM-SRAM MSBs");
                                if (r == 1) {
                                    test = "Walk 0's-SRAM MSBs";
                                    break;
                                }
                            }
                            if (mode != 0)
                                k = 99;
                        }
                    }
                }
            }
        }
        if (r == 1) {
            old_number_text(num, a);
            strcpy(msg[0], "Adrs  : ");
            str_append(msg[0], num);
        } else {
            str_copy(msg[0], 0);
        }
        show_error(r, video_chips_text, msg);
    }
}
