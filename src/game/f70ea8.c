/* FUNC 0x70EA8 0x14 */
extern unsigned char *effect_ptr;

/* The task "get_game_info" begins anew. */
void foe_info_reset(void)
{
    effect_ptr[0x44] = 0xFF;
}
