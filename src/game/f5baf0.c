/* FUNC 0x5BAF0 0xBC */
/* DATA 0x279638 */
extern unsigned int mode_timer;
extern void draw_picture(int, short, short, short);

unsigned char shake_stick_steps[2] = {0};

/* The stick that goes left and right: the player of side c is to shake it. */
void draw_shake_stick(unsigned char c)
{
    short b[2][2] = {{5, 9}, {0x35, 9}};
    unsigned short a[2] = {0x5f, 0x60};

    if ((mode_timer & 7) == 0)
        shake_stick_steps[c]++;
    draw_picture(a[shake_stick_steps[c] & 1], b[c][0], b[c][1], 0);
}
