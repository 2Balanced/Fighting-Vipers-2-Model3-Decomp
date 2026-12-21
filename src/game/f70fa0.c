/* FUNC 0x70FA0 0x9C */
extern unsigned char random_hash(void);
extern void random_fighters_reset(unsigned char);
extern unsigned char fighter_used[];

/* Picks at random a fighter who hasn't come up yet. */
signed char random_fighter(unsigned char c)
{
    unsigned char i;
    unsigned int n;

    i = random_hash() & 0xF;
    n = 0;
    while (1) {
        if (fighter_used[i] == 0)
            break;
        n++;
        i++;
        if (i > 15)
            i = 0;
        if (n > 15)
            random_fighters_reset(c);
    }
    fighter_used[i] = 1;
    return i;
}
