/* FUNC 0x7249C 0x134 */
extern void (*D_2444C[])(void);
extern unsigned char D_58FDB4, D_58145A, D_58FDB0, D_58FDA3, D_58FD9F, D_581452, D_5818ED, D_58FDA7, D_58FDA6;
extern int D_580EB4, D_5819F8, D_580DA0;
extern int *D_75128, *D_7511C, *D_75120;
extern void task_stop(int *);
extern void set_stage_fog(void), stop_stage_ambience(void), load_stage_record(void);
extern void draw_staff_page(int);

/* Runs the ending; start skips its replays. */
void ending_step(void)
{
    D_2444C[D_58FDB4]();
    if (D_58FDB4 <= 4) {
        if ((D_58145A == 1 && (D_580EB4 & 0x10)) || (D_58145A == 2 && (D_580EB4 & 0x20))) {
            task_stop(D_75128);
            task_stop(D_7511C);
            task_stop(D_75120);
            set_stage_fog();
            D_58FDB0 = 0;
            D_58FDB4 = 5;
            D_58FDA3 = 0;
            D_58FD9F = 4;
            D_580DA0 = D_5819F8;
            stop_stage_ambience();
            load_stage_record();
            draw_staff_page(0xA);
            if (D_581452 == 3) {
                D_5818ED = 4;
                D_58FDA7 = 0;
                D_58FDA6 = 0;
            }
        }
    }
}
