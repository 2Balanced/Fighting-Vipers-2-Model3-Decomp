/* FUNC 0x5CCCC 0x48 */
extern unsigned char who_plays;
extern void slide_lines(int, int);
extern void draw_super_ko_signs_survival(void);

/* The line SURVIVAL MODE at the top. */
void draw_survival_line(void)
{
    if (who_plays == 1)
        slide_lines(0x99, 0);
    else
        slide_lines(0, 0x99);
    draw_super_ko_signs_survival();
}
