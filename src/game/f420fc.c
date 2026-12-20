/* FUNC 0x420FC 0x10 */
/* Event 29: nothing, only goes on to the next one. The only load-add-store increment in the game
   built in r11 with addi; the 58 others (event_unused_28, event_unused_30 next door) use r0 and
   addic. A register variable on r11 reproduces it. */
void event_unused_29(void *a, void *b, char **c)
{
    register char *p asm("r11");

    p = *c;
    p += 8;
    *c = p;
}
