/* FUNC 0x57228 0x3C */
extern int player_draw_trails();
extern int D_7511C, D_75120;

/* Draws the trails of both fighters. */
void draw_trails(void)
{
    player_draw_trails(D_7511C);
    player_draw_trails(D_75120);
}
