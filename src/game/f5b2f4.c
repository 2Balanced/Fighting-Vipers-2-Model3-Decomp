/* FUNC 0x5B2F4 0x5C */
extern int vblank_count;
extern void draw_picture(int, int, int, int);
extern void erase_picture(int, int, int, int);

/* The blinking REPLAY. */
void draw_replay(void)
{
    int v = vblank_count & 0x1F;

    if (v <= 0x18)
        draw_picture(0x45, 0x15, 0x29, 0);
    else
        erase_picture(0x45, 0x15, 0x29, 0);
}
