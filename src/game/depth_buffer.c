/* FUNC 0x36100 0x650 */
/* RODATA 0xA0BC8 */
/* DATA 0x2742B4 */

/* Test mode: the depth buffer */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips, jtag_mask_none[], jtag_mask_all[];
extern char *depth_chips_text;

extern int next_test_value(char *, char *);
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern int jtag_scan_compare();
extern void old_number_text(char *, unsigned int);
extern void str_append(char *, char *);
extern void str_copy(char *, int);
extern void show_error(int, char *, char **);
extern char *strcpy(char *, const char *);

/* The menu for the depth buffer, ended by 0. */
char *depth_buffer_items[] = {"Quick Test (walk 1's/0's)", "Full Test", 0};

/* The test of the depth buffer. */
void test_depth_buffer(int *m, int mode)
{
    int out[4], in[4];
    char num[16];
    char text[0x80];
    char *msg[2];
    char *title, *test;
    unsigned int a, b, i;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = next_test_value("Depth Buffer Test Menu", depth_buffer_items);
        if (k != 0)
            break;
        title = "DBM Quick Test";
        jtag_mode_word(0x77, 0x8000, m);
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a | 0x100000;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
            in[0] = a;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 0xB, 5, m);
        }
        for (a = 1; a <= 0x7FFFF; a <<= 1) {
            in[0] = a;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
            in[0] = a;
            r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0xB, 5, m, in,
                                  "EARTH DBM-DRAM (walk 1's)");
            if (r == 1) {
                test = "Walk 1's-DRAM";
                break;
            }
        }
        for (a = 1; a <= 0x3F; a <<= 1) {
            in[0] = a | 0x300000;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
            in[0] = a | 0x200000;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 0xB, 5, m);
        }
        if (r != 1) {
            for (a = 1; a <= 0x3F; a <<= 1) {
                in[0] = a | 0x200000;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
                in[0] = a | 0x200000;
                r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0xB, 5, m, in,
                                      "EARTH DBM-SRAM (walk 1's)");
                if (r == 1) {
                    test = "Walk 1's-SRAM";
                    break;
                }
            }
            if (r != 1) {
                for (i = 0; i <= 0x1FF; i++) {
                    in[0] = (i << 10) | 0x100000;
                    jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
                    for (b = 1; b <= 0x27F; b <<= 1) {
                        in[0] = (~i << 10) & ~b;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 0xB, 5, m);
                    }
                }
                for (i = 0; i <= 0x1FF; i++) {
                    in[0] = i << 10;
                    jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
                    for (b = 1; b <= 0x27F; b <<= 1) {
                        in[0] = (~i << 10) & ~b;
                        r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0xB, 5,
                                              m, in,
                                              "EARTH DBM-DRAM (walk 0's)");
                        if (r == 1) {
                            test = "Walk 0's-DRAM";
                            break;
                        }
                    }
                }
                if (r != 1) {
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = (~a & 0x3F) | 0x300000;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
                        in[0] = (~a & 0x3F) | 0x200000;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 0xB, 5, m);
                    }
                    for (a = 1; a <= 0x3F; a <<= 1) {
                        in[0] = (~a & 0x3F) | 0x200000;
                        jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x16, 0, 0, 0xA, 5, m);
                        r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0xB, 5,
                                              m, in,
                                              "EARTH DBM-SRAM (walk 0's)");
                        if (r == 1) {
                            test = "Walk 0's-SRAM";
                            break;
                        }
                    }
                    if (mode != 0)
                        k = 99;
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
        show_error(r, depth_chips_text, msg);
    }
}
