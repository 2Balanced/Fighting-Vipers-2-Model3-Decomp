/* FUNC 0x5DB64 0x44 */
/* DATA 0x27963B */
extern short D_279642;
extern short slide_lines_timer;
extern unsigned char D_279641;

unsigned char D_27963B = 0;
unsigned char D_27963C = 0;

/* Puts the two sliding lines of text back outside the screen. */
void slide_lines_reset(void)
{
    short *p;
    int zero = 0;

    D_279642 = -0x18;
    p = &D_279642;
    p[1] = 0x42;
    slide_lines_timer = 0;
    D_279641 = zero;
    D_27963C = zero;
    D_27963B = zero;
}
