/* FUNC 0x63754 0x2C */
extern void cpu_set_mode(int, int);

/* Chooses mode 13 (gacha) while shaking the stick helps. */
void cpu_try_shake(int x)
{
    if (x & 0x40000)
        cpu_set_mode(x, 13);
}
