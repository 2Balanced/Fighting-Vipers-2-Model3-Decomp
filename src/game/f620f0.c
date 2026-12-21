/* FUNC 0x620F0 0x54 */
/* RODATA 0xB1868 */
extern int frame_count;
extern void draw_big_text(char *, int, int, int);

/* The blinking PRESS START BUTTON. Nothing calls it. */
void draw_press_start(void)
{
    if ((frame_count & 0x1F) <= 0x18)
        draw_big_text("PRESS START BUTTON", 13, 42, 3);
    else
        draw_big_text("                  ", 13, 42, 3);
}
