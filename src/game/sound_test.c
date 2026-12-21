/* FUNC 0x6C04C 0x1E4 */
/* RODATA 0xB2638 */

/* Test mode: the sound test */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char text_layer[];
extern short sound_test_no;
extern char *test_sound_names[];
extern int test_sounds[];

extern void clear_text_layer(void);
extern int sprintf(char *, const char *, ...);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* The page SOUND TEST of the test mode. */
void draw_sound_test(void)
{
    char buf[0x100];

    clear_text_layer();
    draw_text("SOUND TEST", text_layer, 0x1A, 5, 0, 0);
    draw_text("SOUND_NO   :", text_layer, 0x10, 0x10, 0, 0);
    sprintf(buf, "%d", sound_test_no);
    draw_text(buf, text_layer, 0x1D, 0x10, 0, 0);
    draw_text("SOUND_NAME :", text_layer, 0x10, 0x12, 0, 0);
    sprintf(buf, "%s", test_sound_names[sound_test_no]);
    draw_text(buf, text_layer, 0x1D, 0x12, 0, 0);
    draw_text("SOUND_CODE :", text_layer, 0x10, 0x14, 0, 0);
    sprintf(buf, "0x%08x", test_sounds[sound_test_no]);
    draw_text(buf, text_layer, 0x1D, 0x14, 0, 0);
    draw_text("PRESS SERVICE+TEST BUTTON TO SEND SOUND CODE", text_layer, 0xA, 0x29, 0, 0);
    draw_text("PRESS SERVISE BUTTON TO SELECT SOUND", text_layer, 0xE, 0x2B, 0, 0);
    draw_text("PRESS TEST BUTTON TO EXIT", text_layer, 0x12, 0x2D, 0, 0);
}
