/* FUNC 0x72AA4 0x54 */
extern int D_5819F8, D_580DA0;
extern unsigned char D_58FDB4;
extern void draw_staff_page(int);

/* Ending: the last page of the staff after two seconds. */
void ending_last_page(void)
{
    if (D_5819F8 - D_580DA0 > 0x7F) {
        D_580DA0 = D_5819F8;
        D_58FDB4++;
        draw_staff_page(11);
    }
}
