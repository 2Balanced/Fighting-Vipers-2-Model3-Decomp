/* FUNC 0x643C8 0x2C */
extern void *cpu_start_sequence(int, int);
extern void cpu_end_mode(void *);

/* Mode 14 (revise): a short guard turns it to the opponent. */
void cpu_mode_face(void)
{
    void *p = cpu_start_sequence(0x170, 0);

    cpu_end_mode(p);
}
