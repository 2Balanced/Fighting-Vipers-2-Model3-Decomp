/* FUNC 0x60F40 0x130 */
/* RODATA 0xB17D0 */
extern unsigned char D_120550, D_580A21, D_580A22;
extern int D_58FD54, D_580A24;
extern void clear_text_layer(void);

/* The pages of the rankings in the order they are shown, 320 frames each, when the option SURVIVAL
   MODE is off. */
const unsigned char D_B17D0[] = {0, 1, 2, 3, 4, 5, 9, 10, 11, 0, 0, 0};
/* The same with the pages of the survival mode, 6 to 8. */
const unsigned char D_B17DC[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11};

/* The next page of the rankings every 320 frames. */
void ranking_next_page(void)
{
    if (D_120550 != 0) {
        if (D_58FD54 > 0xDC0) {
            D_580A22 = 0;
            D_580A24 = 0x140;
        } else {
            if (D_580A24 == 0x140) {
                clear_text_layer();
                D_580A24 = 0;
                D_580A22++;
            }
            D_580A24++;
        }
        D_580A21 = D_B17DC[D_580A22];
    } else {
        if (D_58FD54 > 0xA00) {
            D_580A22 = 0;
            D_580A24 = 0x140;
        } else {
            if (D_580A24 == 0x140) {
                clear_text_layer();
                D_580A24 = 0;
                D_580A22++;
            }
            D_580A24++;
        }
        D_580A21 = D_B17D0[D_580A22];
    }
}
