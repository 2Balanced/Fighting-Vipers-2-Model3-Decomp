/* FUNC 0x7126C 0x40 */
extern unsigned char stage_no;
extern int random_stage(void);

/* Picks the stage of a match at random. */
void choose_random_stage(void)
{
    stage_no = random_stage();
}
