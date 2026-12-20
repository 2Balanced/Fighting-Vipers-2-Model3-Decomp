/* FUNC 0x70EA8 0x14 */
extern unsigned char *D_7514C;

/* The task "get_game_info" begins anew. */
void foe_info_reset(void)
{
    D_7514C[0x44] = 0xFF;
}
