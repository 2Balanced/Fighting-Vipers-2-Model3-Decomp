/* FUNC 0x355CC 0x110 */
/* RODATA 0xA0A44 */
/* DATA 0x274284 */

/* Test mode: the culling memory */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int jtag_other_chips, culling_chips_text, jtag_zeros[], chip_culling[];

extern unsigned int next_test_value(char *, char *);
extern void test_memory_walk(int, int, int, int, int, int, int, int, int, int *, int, int);
extern void wait_vblank(void);
extern void real3d_send_to(int, int, int, void *, int);
extern int real3d_flush(int);

/* The menu for the culling memory, ended by 0. */
char *culling_memory_items[] = {"Normal Memory Tests", "Refresh Test", "Clear Memory", 0};

/* The tests of the culling memory. "Refresh Test" does nothing. */
void test_culling_memory(void)
{
    unsigned int i;

    for (;;) {
        switch (next_test_value("Culling Memory Main Menu", culling_memory_items)) {
        case 0:
            test_memory_walk(0x80000, jtag_other_chips + 0x14, 0, 0, 0x12, jtag_other_chips + 0x20, 0, 0,
                             0x13, chip_culling, culling_chips_text, 0);
            break;
        case 1:
            break;
        case 2:
            wait_vblank();
            for (i = 0; i < 0x80000; i += 0x400)
                real3d_send_to(2, 3, i, jtag_zeros, 0x400);
            real3d_flush(2);
            break;
        default:
            return;
        }
    }
}
