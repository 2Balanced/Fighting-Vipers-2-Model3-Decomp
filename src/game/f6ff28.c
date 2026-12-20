/* FUNC 0x6FF28 0x54 */
extern unsigned char D_58145A, D_58145C, D_58FD9F;
extern int D_11F024[];

/* Bookkeeping: somebody goes on after a defeat. */
void count_continue(void)
{
    int *p;
    int idx;

    if (D_58145A - 1u > 1)
        return;
    if (D_58145C == 8)
        idx = 0x1F;
    else
        idx = D_58FD9F;
    p = D_11F024;
    p[idx + 0xF0]++;
}
