/* FUNC 0x35090 0x53C */
/* RODATA 0xA09C4 */
/* DATA 0x274278 */
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips;
extern int jtag_mask_none[], jtag_mask_all[], jtag_zeros[];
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
char *memory_walk_items[] = {"Quick Test (walk 1's/0's)", "Full Test", 0};

/* Tests a memory through the chip's test port: a single 1 and then a single 0 in every address and
   data bit. */
int test_memory_walk(int size, int a1, int b1, int c1, int d1, int a2, int b2, int c2, int d2,
            int *m, char *pos, int mode)
{
    int out[8], in[8];
    char text[0x80];
    char num[16];
    char line[0x40];
    char title[0x40];
    int save[2];
    char *msg[2];
    char *name, *test;
    int k;
    unsigned int a, lim, bit;
    unsigned char r;

    lim = 1 << (a1 - jtag_other_chips - 1);
    msg[0] = text;
    r = 0;
    msg[1] = 0;
    strcpy(title, "Memory Test:");
    str_append(title, pos);
    k = 0;
    bit = lim;
    jtag_scan(save, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 8, 5, m);
    for (;;) {
        jtag_mode_word(0x77, save[0], m);
        if (mode == 0)
            k = next_test_value(title, memory_walk_items);
        jtag_mode_word(0x77, size, m);
        if (k == 0) {
            name = "Quick Test";
            strcpy(line, "Walk 1's:");
            str_append(line, pos);
            for (a = 1; a < lim; a <<= 1) {
                in[0] = a | bit;
                jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                in[0] = a;
                jtag_scan(out, in, jtag_mask_all, a2, b2, c2, d2, 5, m);
            }
            for (a = 1; a < lim; a <<= 1) {
                in[0] = a;
                jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                r = jtag_scan_compare(out, jtag_zeros, jtag_mask_none, a2, b2, c2, d2, 5, m, in, line);
                if (r == 1) {
                    test = "Walk 1's";
                    break;
                }
            }
            if (r == 0) {
                strcpy(line, "Walk 0's:");
                str_append(line, pos);
                for (a = 1; a < lim; a <<= 1) {
                    in[0] = ~a | bit;
                    jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                    in[0] = ~a;
                    jtag_scan(out, in, jtag_mask_all, a2, b2, c2, d2, 5, m);
                }
                for (a = 1; a < lim; a <<= 1) {
                    in[0] = ~a & ~bit;
                    jtag_scan(out, in, jtag_mask_all, a1, b1, c1, d1, 5, m);
                    in[0] = ~a;
                    r = jtag_scan_compare(out, jtag_zeros, jtag_mask_none, a2, b2, c2, d2, 5, m, in, line);
                    if (r == 1) {
                        test = "Walk 0's";
                        break;
                    }
                }
            }
            if (mode != 0)
                k = 0x63;
        } else {
            jtag_mode_word(0x77, save[0], m);
            return r;
        }
        jtag_mode_word(0x77, save[0], m);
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
