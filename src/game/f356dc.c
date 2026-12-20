/* FUNC 0x356DC 0x504 */
/* RODATA 0xA0A94 */
/* DATA 0x274294 */
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int D_580BEC;
extern char *D_11049C;
extern int D_580BF8[], D_300000[], D_300144[];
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

/* The menu for the polygon memory, ended by 0. */
char *D_274294[] = {"Quick Test (walk 1's/0's)", "Full Test", "Refresh Test", 0};

/* The test of the polygon memory. */
void test_polygon_memory(int mode)
{
    char num[16];
    char text[0x80];
    int out[2], in[2], one[2];
    char *msg[2];
    char *title, *test;
    unsigned int a;
    unsigned char r;
    int k;

    msg[0] = text;
    msg[1] = 0;
    one[0] = 1;
    k = 0;
    for (;;) {
        if (mode == 0)
            k = next_test_value("Polygon RAM Test Menu", D_274294);
        if (k != 0)
            break;
        title = "Poly RAM Quick Test";
        jtag_mode_word(0x77, 0x0, D_580BF8);
        jtag_mode_word(0x77, 0x2000, D_580BF8);
        wait_time(0, 5000);
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            in[0] = a;
            jtag_scan(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
            jtag_scan(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0x10, 5, D_580BF8);
            jtag_scan(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
        }
        jtag_mode_word(0x77, 0x6000, D_580BF8);
        wait_time(0, 5000);
        for (a = 1; a <= 0x3FFFF; a <<= 1) {
            in[0] = a;
            jtag_scan(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
            jtag_scan(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
            r = jtag_scan_compare(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0x11, 5, D_580BF8, in,
                                  "Venus Poly RAM");
            if (r == 1) {
                test = "Walk 1's";
                break;
            }
        }
        if (r != 1) {
            jtag_mode_word(0x77, 0x2000, D_580BF8);
            wait_time(0, 5000);
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                in[0] = ~a & 0x3FFFF;
                jtag_scan(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
                in[0] = ~a;
                jtag_scan(out, in, D_300144, D_580BEC + 0x20, 0, 0, 0x10, 5, D_580BF8);
                jtag_scan(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
            }
            jtag_mode_word(0x77, 0x6000, D_580BF8);
            wait_time(0, 5000);
            for (a = 1; a <= 0x3FFFF; a <<= 1) {
                in[0] = ~a & 0x3FFFF;
                jtag_scan(out, in, D_300144, D_580BEC + 0x1C, 0, 0, 0xC, 5, D_580BF8);
                jtag_scan(out, one, D_300144, D_580BEC + 0x18, 0, 0, 0xF, 5, D_580BF8);
                in[0] = ~a;
                r = jtag_scan_compare(out, in, D_300000, D_580BEC + 0x20, 0, 0, 0x11, 5, D_580BF8, in,
                                      "Venus Poly RAM");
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
            jtag_mode_word(0x77, 0, D_580BF8);
        } else {
            str_copy(msg[0], 0);
        }
        show_error(r, D_11049C, msg);
    }
}
