/* FUNC 0x71DDC 0xEC */
extern unsigned int *D_7511C, *D_75120;
extern unsigned int *D_75108, *D_7510C;
extern unsigned int game_flags;
extern unsigned char who_plays;
extern unsigned int main_mode_mask, sub_mode_mask;
extern unsigned char D_120558;
extern unsigned int win_streak;
extern unsigned char D_581691, D_581693;

extern void start_button_take(void);

/* During a game: the other player may join. */
void start_button_join(void)
{
    unsigned int a = *D_7511C | *D_75120;
    unsigned int f = game_flags;
    int mode = who_plays;
    unsigned int m = main_mode_mask;
    unsigned int n = sub_mode_mask;

    if ((a & 0x4000000) && !(m & 0x3000000))
        return;
    if (f & 8)
        return;
    if (mode == 3) {
        if (D_120558 != 0 && D_120558 >= win_streak)
            return;
        if (D_581691 != D_581693) {
            if (n != 0)
                return;
        }
    } else if (mode != 0) {
        if (!((*D_75108 | *D_7510C) & 2))
            return;
    }
    start_button_take();
}
