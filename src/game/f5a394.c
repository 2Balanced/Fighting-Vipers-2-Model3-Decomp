/* FUNC 0x5A394 0x30 */
extern int draw_picture(int, int, int, int);

/* Draws GAME OVER. */
int draw_game_over(void)
{
    return draw_picture(0x2e, 0xc, 0x19, 0);
}
