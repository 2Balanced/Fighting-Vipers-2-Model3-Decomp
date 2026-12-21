/* FUNC 0x6E714 0x74 */
typedef struct {
    char to_start, to_continue;
} Credits;

extern Credits credit_pairs[];         /* in draw_coin_settings's rodata */
extern char credit_to_start, credit_to_continue;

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
    credit_to_start = credit_pairs[*p].to_start;
    credit_to_continue = credit_pairs[*p].to_continue;
}
