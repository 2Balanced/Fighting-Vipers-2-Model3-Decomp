/* FUNC 0x57CBC 0x44 */
extern int *D_75120, *D_75128;
extern void player_move_cloth(int *);

/* One frame of the task "cloth1". */
void cloth1_step(void)
{
    int *p = D_75120;

    if ((*D_75128 | *p) & 1)
        player_move_cloth(p);
}
