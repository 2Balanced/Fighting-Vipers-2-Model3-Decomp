/* FUNC 0x37798 0x348 */
/* RODATA 0xA0EA8 */
/* DATA 0x2742DC */

/* Test mode: the checksums of the ROMs */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern char text_layer[];
extern int jtag_mask_none[81], jtag_mask_all[81], chip_polygon[], jtag_other_chips;

extern int next_test_value(char *, char *);
extern int jtag_mode_word(unsigned char, int, int *);
extern void jtag_scan();
extern void wait_vblank(void);
extern void draw_text(char *, char *, int, int, int, int);

char *rom_checksum_items[] = {"All Words", 0};

/* Has the polygon chip add up the video ROMs and compares the sums. */
void test_rom_checksums(unsigned short *sums, char **names)
{
    unsigned int buf[16];
    unsigned int res[2], arg[2], lo, hi;
    unsigned int *p;
    unsigned int i, j, k, top;
    int m;

    while (next_test_value("Checksum ROM", rom_checksum_items) == 0) {
        top = 0x800000;
        m = jtag_mode_word(0x77, 0x86000, chip_polygon);
        p = buf;
        for (i = 0; i < 8; i++) {
            arg[0] = (i << 24) | 0x100000;
            jtag_scan(res, arg, jtag_mask_all, jtag_other_chips + 0x1C, 0, 0, 0xC, 5, chip_polygon);
            arg[0] = 0x700000;
            jtag_scan(res, arg, jtag_mask_all, jtag_other_chips + 0x18, 0, 0, 0xF, 5, chip_polygon);
            for (j = 0; j < 32; j++)
                wait_vblank();
            arg[0] = 0x700000;
            jtag_scan(res, arg, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0x16, 5, chip_polygon);
            lo = res[0] & 0xFFFF;
            hi = (res[0] >> 16) & 0xFFFF;
            arg[0] = (i << 24) | 0x800000;
            jtag_scan(res, arg, jtag_mask_all, jtag_other_chips + 0x1C, 0, 0, 0xC, 5, chip_polygon);
            arg[0] = top;
            jtag_scan(res, arg, jtag_mask_all, jtag_other_chips + 0x18, 0, 0, 0xF, 5, chip_polygon);
            for (j = 0; j < 32; j++)
                wait_vblank();
            arg[0] = top;
            jtag_scan(res, arg, jtag_mask_none, jtag_other_chips + 0x20, 0, 0, 0x16, 5, chip_polygon);
            lo += res[0] & 0xFFFF;
            hi += (res[0] >> 16) & 0xFFFF;
            *p++ = lo & 0xFFFF;
            *p++ = hi & 0xFFFF;
        }
        for (k = 0; k < 16; k++) {
            if (*sums++ == buf[k])
                draw_text("GOOD", text_layer, 0x27, k * 2 + 9, 0, 0);
            else
                draw_text("BAD ", text_layer, 0x27, k * 2 + 9, 0, 0);
            draw_text(*names++, text_layer, 0xF, k * 2 + 9, 0, 0);
        }
        jtag_mode_word(0x77, m, chip_polygon);
    }
}
