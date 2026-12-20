/* FUNC 0x631F4 0x34 */
extern int cpu_set_mode(int, int);

/* Chooses mode 4 (rise) when it lies on the ground. */
void cpu_try_rise(unsigned int x)
{
    if (x & 0x20000000) {
        if (!(x & 0x10000000))
            cpu_set_mode(x, 4);
    }
}
