/* FUNC 0x71EC8 0x150 */
extern int D_5813F0, D_580EA4;
extern unsigned char D_58145A, D_5814A9, D_581691, D_581693;
extern int *D_75108, *D_7510C;
extern void credit_continue(unsigned char), credit_continue_vs(unsigned char);
extern void start_button_take(void);

/* At CONTINUE and at the end: go on, or a new game. */
void start_button_continue(void)
{
    int a = D_5813F0;
    unsigned char m = D_58145A;
    int b = D_580EA4;
    int c = *D_75108;
    int d = *D_7510C;

    if (m == 1) {
        if ((b & 0x10) && !(c & 2) && !(a & 0x20000000))
            credit_continue(1);
    } else if (m == 2) {
        if ((b & 0x20) && !(d & 2) && !(a & 0x10000000))
            credit_continue(2);
    } else if (m == 3) {
        int same = D_581691 == D_581693;

        if (D_5814A9 == 1 && !(b & 0x10)) {
            if (same) {
                if (!(c & 0xE) && !(a & 0x20000000))
                    credit_continue_vs(1);
            } else
                start_button_take();
        } else if (D_5814A9 == 2 && !(b & 0x20)) {
            if (!same)
                start_button_take();
            else if (!(*D_7510C & 0xE) && !(a & 0x10000000))
                credit_continue_vs(2);
        }
    }
}
