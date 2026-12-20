/* FUNC 0x6E714 0x74 */
typedef struct {
    char to_start, to_continue;
} Credits;

extern Credits D_B2F07[];              /* in draw_coin_settings's rodata */
extern char D_580D7A, D_580D78;

/* CREDIT TO START and CREDIT TO CONTINUE go together: one of eleven pairs. The second byte of a
   pair is read as base + i*2 then offset 1 (add, lbz 1(r9)); writing tbl[i * 2 + 1] folds the 1
   into the base address instead. */
void change_credits_to_start(signed char a, signed char *p)
{
    *p += a;
    if (*p < 0)
        *p = 10;
    else if (*p > 10)
        *p = 0;
    D_580D7A = D_B2F07[*p].to_start;
    D_580D78 = D_B2F07[*p].to_continue;
}
