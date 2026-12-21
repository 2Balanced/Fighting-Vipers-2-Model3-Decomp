/* FUNC 0x72AA4 0x54 */
extern int vblank_count, ending_part_start;
extern unsigned char ending_state;
extern void draw_staff_page(int);

/* Ending: the last page of the staff after two seconds. */
void ending_last_page(void)
{
    if (vblank_count - ending_part_start > 0x7F) {
        ending_part_start = vblank_count;
        ending_state++;
        draw_staff_page(11);
    }
}
