/* FUNC 0x57228 0x3C */
extern int player_draw_trails();
extern int player0_ptr, player1_ptr;

/* Draws the trails of both fighters. */
void draw_trails(void)
{
    player_draw_trails(player0_ptr);
    player_draw_trails(player1_ptr);
}
