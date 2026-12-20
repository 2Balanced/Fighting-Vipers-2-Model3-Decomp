/* FUNC 0x503F8 0x44 */
/* DATA 0x274A28 */
extern int D_7511C, D_75120;
extern void stance_name(int, char **);

extern char D_A1ECC[];

/* Where the debug window reads the stance of player 0 as text. */
char *D_274A28 = D_A1ECC;
/* The same for player 1. */
char *D_274A2C = D_A1ECC;

/* Puts the names of both fighters' stances where the debug windows read them. */
void players_stance_names(void)
{
    stance_name(D_7511C, &D_274A28);
    stance_name(D_75120, &D_274A2C);
}
