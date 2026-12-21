/* FUNC 0x37AE0 0x78 */
/* RODATA 0xA0ED4 */

/* A number in hexadecimal on the text layer */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern short text_layer[];

extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);

/* Draws a hexadecimal number at (a, b); the number itself is missing from the call. Nothing calls
   it. */
void draw_hex(unsigned char a, unsigned char b)
{
    char buf[256];

    sprintf(buf, "%04x");
    draw_text(buf, text_layer, a, b, 0, 0);
}
