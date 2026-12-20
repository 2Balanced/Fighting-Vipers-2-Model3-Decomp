/* FUNC 0x6FE28 0x48 */
extern unsigned char D_58145A;
extern int D_58141C, D_581404;
extern void count_vs_result(void);
extern void count_round_time(int);

/* Bookkeeping: a round between two players is over. */
void count_round(void)
{
    if (D_58145A == 3) {
        count_vs_result();
        count_round_time(D_58141C - D_581404);
    }
}
