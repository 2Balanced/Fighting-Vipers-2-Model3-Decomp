/* FUNC 0x420FC 0x10 */
/* The only load-add-store increment in the game built in r11 with addi; the
   58 others (F_420EC, F_4210C next door) use r0 and addic. A register variable
   on r11 reproduces it. */
void F_420FC(void *a, void *b, char **c)
{
    register char *p asm("r11");

    p = *c;
    p += 8;
    *c = p;
}
