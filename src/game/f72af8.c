/* FUNC 0x72AF8 0x84 */
extern int D_5819F8, D_580DA0, D_580DAC;
extern unsigned char D_58FDB4, D_58FD9A;
extern int D_7515C;
extern void F_67B80(int, void (*)());
extern void camera_draw_view();

void F_72AF8(void)
{
    if (D_5819F8 - D_580DA0 > 0x7f) {
        F_67B80(D_7515C, camera_draw_view);
        D_58FDB4 = 0;
        D_580DAC = D_5819F8 - D_580DAC;
        D_58FD9A++;
    }
}
