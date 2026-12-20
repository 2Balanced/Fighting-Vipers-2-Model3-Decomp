/* FUNC 0x72AF8 0x84 */
extern int D_5819F8, D_580DA0, D_580DAC;
extern unsigned char D_58FDB4, D_58FD9A;
extern int D_7515C;
extern void task_start(int, void (*)());
extern void camera_draw_view();

/* Ending: two seconds later the main mode goes on. */
void ending_finish(void)
{
    if (D_5819F8 - D_580DA0 > 0x7f) {
        task_start(D_7515C, camera_draw_view);
        D_58FDB4 = 0;
        D_580DAC = D_5819F8 - D_580DAC;
        D_58FD9A++;
    }
}
