/* FUNC 0x6E714 0x74 */
typedef struct {
    char a, b;
} Pair;

extern Pair D_B2F07[];              /* in F_6E0E8's rodata */
extern char D_580D7A, D_580D78;

/* Adds a to *p, wrapping it within 0..10, and copies the pair of bytes for
   that entry into D_580D7A and D_580D78. The table is of two-byte records:
   the second byte is read as base + i*2 then offset 1 (add, lbz 1(r9));
   writing tbl[i * 2 + 1] folds the 1 into the base address instead. */
void F_6E714(signed char a, signed char *p)
{
    *p += a;
    if (*p < 0)
        *p = 10;
    else if (*p > 10)
        *p = 0;
    D_580D7A = D_B2F07[*p].a;
    D_580D78 = D_B2F07[*p].b;
}
