/* FUNC 0x7126C 0x40 */
extern unsigned char D_58FD9F;
extern int random_stage(void);

/* Picks the stage of a match at random. */
void choose_random_stage(void)
{
    D_58FD9F = random_stage();
}
