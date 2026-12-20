/* FUNC 0x728C8 0x90 */
extern unsigned char D_581452, D_58FDA3, D_58FDB4;
extern int D_5819F8, D_58FD8C, D_274634, D_75128;
extern void (*D_24474[])();
extern void task_stop(int);

/* Ending: shows the replay for 224 frames. */
void ending_show_replay(void)
{
    if (D_581452 == 3)
        D_24474[D_58FDA3]();
    if (D_5819F8 - D_58FD8C > 0xdf) {
        task_stop(D_75128);
        D_274634 = 0;
        D_58FDB4++;
    }
}
