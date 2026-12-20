/* FUNC 0x503F8 0x44 */
/* DATA 0x274A28 */
extern int D_7511C, D_75120;
extern void F_5043C(int, char **);

extern char D_A1ECC[];

/* Where the debug window reads the stance of player 1 as text. */
char *D_274A28 = D_A1ECC;
/* The same for player 2. */
char *D_274A2C = D_A1ECC;

void F_503F8(void)
{
    F_5043C(D_7511C, &D_274A28);
    F_5043C(D_75120, &D_274A2C);
}
