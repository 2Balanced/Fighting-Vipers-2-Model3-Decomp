/* FUNC 0x35BE0 0x520 */
/* RODATA 0xA0B2C */
/* DATA 0x2742A4 */

/* Test mode: the polygon FIFO */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips, chip_polygon[], jtag_mask_none[], jtag_mask_all[];
extern char *polygon_fifo_chips_text;

extern int next_test_value(char *, char *);
extern int jtag_mode_word(unsigned char, int, int *);
extern void wait_time(int, int);
extern void jtag_scan();
extern int jtag_scan_compare();
extern void old_number_text(char *, unsigned int);
extern void str_append(char *, char *);
extern void str_copy(char *, int);
extern void show_error(int, char *, char **);
extern char *strcpy(char *, const char *);

/* The menu for the polygon FIFO, ended by 0. */
char *polygon_fifo_items[] = {"Quick Test (walk 1's/0's)", "Full Test", "Refresh Test", 0};

/* The test of the polygon FIFO. */
void test_polygon_fifo(int mode)
{
    char num[16];
    char text[0x80];
    int out[2], in[2];
    char *msg[2];
    char *title, *test;
    unsigned int a;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = next_test_value("Polygon FIFO Test Menu", polygon_fifo_items);
        if (k != 0)
            break;
        title = "Poly FIFO Quick Test";
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            jtag_mode_word(0x77, 0x38010, chip_polygon);
            in[0] = a;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x12, 5, chip_polygon);
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x13, 5, chip_polygon);
            jtag_mode_word(0x77, 0x38000, chip_polygon);
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 0x14, 5, chip_polygon);
        }
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            jtag_mode_word(0x77, 0x38010, chip_polygon);
            in[0] = a + 1;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x12, 5, chip_polygon);
            in[0] = a;
            jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x13, 5, chip_polygon);
            jtag_mode_word(0x77, 0x28000, chip_polygon);
            r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0x15, 5,
                                  chip_polygon, in,
                                  "Venus Poly FIFO");
            if (r == 1) {
                test = "Walk 1's";
                break;
            }
        }
        if (r != 1) {
            jtag_mode_word(0x77, 0x38010, chip_polygon);
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                jtag_mode_word(0x77, 0x38010, chip_polygon);
                in[0] = ~a;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x12, 5, chip_polygon);
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x13, 5, chip_polygon);
                jtag_mode_word(0x77, 0x38000, chip_polygon);
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 0x14, 5, chip_polygon);
            }
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                jtag_mode_word(0x77, 0x38010, chip_polygon);
                in[0] = ~a + 1;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x12, 5, chip_polygon);
                in[0] = ~a;
                jtag_scan(out, in, jtag_mask_all, jtag_other_chips + 0x12, 0, 0, 0x13, 5, chip_polygon);
                jtag_mode_word(0x77, 0x28000, chip_polygon);
                r = jtag_scan_compare(out, in, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0x15, 5,
                                      chip_polygon, in,
                                      "Venus Poly FIFO");
            if (r == 1) {
                test = "Walk 0's";
                break;
            }
            }
            if (mode != 0)
                k = 99;
        }
        if (r == 1) {
            old_number_text(num, a);
            strcpy(msg[0], "Adrs  : ");
            str_append(msg[0], num);
        } else {
            str_copy(msg[0], 0);
        }
        show_error(r, polygon_fifo_chips_text, msg);
    }
}
