/* FUNC 0x55FD8 0x98 */
extern int D_580D24, D_580D30, D_2750BC, D_2750D8;
extern int D_33ACDC[];
extern void texture_load_piece(int *, int);
extern void texture_queue_clear_first(void);

/* Loads a piece of the first queue. 0 if it is empty. */
int texture_loader_step_first(void)
{
    int *tbl = D_33ACDC;
    int i = D_580D24;
    int *a = &tbl[i * 4];
    int b = *a;

    if (i != D_580D30) {
        texture_load_piece(a, b);
        if (D_2750BC == 0) {
            D_2750D8 = 0x63;
            D_580D24 = D_580D24 + 1;
            if (D_580D24 > 0xff)
                D_580D24 = D_2750BC;
        }
        return 1;
    }
    texture_queue_clear_first();
    return 0;
}
