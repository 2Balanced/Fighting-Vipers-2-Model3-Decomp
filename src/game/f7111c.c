/* FUNC 0x7111C 0xB4 */
extern unsigned char random_hash(void);
extern void random_stages_reset(void);
extern unsigned char stage_used[];

/* Picks at random a stage that hasn't come up yet. */
signed char random_stage(void)
{
    unsigned char i;
    unsigned int n;

    i = random_hash() % 27;
    n = 0;
    while (1) {
        if (stage_used[i] == 0)
            break;
        n++;
        i++;
        if (i > 26)
            i = 0;
        if (n > 26)
            random_stages_reset();
    }
    stage_used[i] = 1;
    return i;
}
