/* FUNC 0x57CBC 0x44 */
extern int *player1_ptr, *replay_ptr;
extern void player_move_cloth(int *);

/* One frame of the task "cloth1". */
void cloth1_step(void)
{
    int *p = player1_ptr;

    if ((*replay_ptr | *p) & 1)
        player_move_cloth(p);
}
