/* FUNC 0x57C78 0x44 */
extern int *D_75128, *D_7511C;
extern void player_move_cloth(int *);

/* One frame of the task "cloth0". */
void cloth0_step(void)
{
    if ((*D_75128 | *D_7511C) & 1)
        player_move_cloth(D_7511C);
}
