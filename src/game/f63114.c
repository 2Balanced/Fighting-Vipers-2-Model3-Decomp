/* FUNC 0x63114 0x2C */
extern void cpu_set_mode(int, int);

/* Chooses mode 1 (furimuki) when the opponent is behind. */
void cpu_try_turn(int x)
{
    if (x & 0x40)
        cpu_set_mode(x, 1);
}
