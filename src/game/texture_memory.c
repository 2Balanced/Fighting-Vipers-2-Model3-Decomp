/* FUNC 0x37218 0x580 */
/* RODATA 0xA0E1C */
/* DATA 0x2742CC */

/* Test mode: the texture memory */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips, jtag_mask_none[], jtag_mask_all[], jtag_zeros[];

extern int next_test_value(char *, char *);
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern int jtag_scan_compare();
extern void old_number_text(char *, unsigned int);
extern void str_append(char *, char *);
extern void str_copy(char *, char *);
extern void show_error(int, char *, char **);
extern char *strcpy(char *, const char *);

/* The menu of the test, ended by 0. */
char *texture_memory_items[] = {"Quick Test (walk 1's/0's)", "Full Test", "Simple Test", 0};

/* The test of one of the four texture memories. */
int test_texture_memory(int size, int a1, int b1, int c1, int d1, int a2, int b2, int c2, int d2,
            int *m, char *pos, int mode)
{
    int out[4], in[4];
    char text[0x100];
    char num[16];
    char line[0x40];
    char title[0x80];
    char *msg[2];
    char *name, *test;
    int k;
    unsigned int a, lim, bit, mask;
    unsigned char r;

    bit = 1 << (a1 - jtag_other_chips - 1);
    msg[0] = text;
    r = 0;
    msg[1] = 0;
    in[1] = 0;
    strcpy(title, "Memory Test:");
    str_append(title, pos);
    mask = 0xFFBFE7FE;
    lim = bit;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = next_test_value(title, texture_memory_items);
        if (k == 0) {
            name = "Quick Test";
            jtag_mode_word(0x77, size, m);
            strcpy(line, "Walk 1's:");
            str_append(line, pos);
            for (a = 2; a < lim >> 1; a <<= 1) {
                if (a == 0x800)
                    continue;
                in[0] = a | bit;
                jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                in[0] = a;
                jtag_scan(out, in, jtag_mask_all, a2, b2, c2, d2, 5, m);
            }
            for (a = 2; a < lim >> 1; a <<= 1) {
                if (a == 0x800)
                    continue;
                in[0] = a;
                jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                r = jtag_scan_compare(out, jtag_zeros, jtag_mask_none, a2, b2, c2, d2, 5, m, in, line);
                if (r == 1) {
                    test = "Walk 1's";
                    if (mode != 0)
                        k = 99;
                    break;
                }
            }
            if (r == 0) {
                in[1] = -1;
                strcpy(line, "Walk 0's:");
                str_append(line, pos);
                for (a = 2; a < lim >> 1; a <<= 1) {
                    if (a == 0x800)
                        continue;
                    in[0] = (~a | bit) & mask;
                    jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                    in[0] = ~a;
                    jtag_scan(out, in, jtag_mask_all, a2, b2, c2, d2, 5, m);
                }
                for (a = 2; a < lim >> 1; a <<= 1) {
                    if (a == 0x800)
                        continue;
                    in[0] = ~a & ~bit & mask;
                    jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                    in[0] = ~a;
                    r = jtag_scan_compare(out, jtag_zeros, jtag_mask_none, a2, b2, c2, d2, 5, m, in, line);
                    if (r == 1) {
                        test = "Walk 0's";
                        if (mode != 0)
                            k = 99;
                        break;
                    }
                }
            }
            if (mode != 0)
                k = 99;
        } else {
            return r;
        }
        if (r == 1) {
            old_number_text(num, a);
            strcpy(msg[0], "Adrs  : ");
            str_append(msg[0], num);
        } else {
            str_copy(line, pos);
            str_copy(msg[0], 0);
        }
        show_error(r, pos, msg);
    }
}
