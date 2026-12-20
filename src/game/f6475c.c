/* FUNC 0x6475C 0x24 */
extern unsigned char random_hash(void);

/* A random number from 0 to 255. */
unsigned char cpu_random(void)
{
    return random_hash();
}
