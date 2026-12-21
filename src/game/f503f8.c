/* FUNC 0x503F8 0x44 */
/* DATA 0x274A28 */
extern int player0_ptr, player1_ptr;
extern void stance_name(int, char **);

extern char D_A1ECC[];

/* Where the debug window reads the stance of player 0 as text. */
char *stance_name_0 = D_A1ECC;
/* The same for player 1. */
char *stance_name_1 = D_A1ECC;

/* Puts the names of both fighters' stances where the debug windows read them. */
void players_stance_names(void)
{
    stance_name(player0_ptr, &stance_name_0);
    stance_name(player1_ptr, &stance_name_1);
}
