/* FUNC 0x57C78 0x44 */
extern int *replay_ptr, *player0_ptr;
extern void player_move_cloth(int *);

/* One frame of the task "cloth0". */
void cloth0_step(void)
{
    if ((*replay_ptr | *player0_ptr) & 1)
        player_move_cloth(player0_ptr);
}
