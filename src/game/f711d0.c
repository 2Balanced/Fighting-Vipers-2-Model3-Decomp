/* FUNC 0x711D0 0x48 */
extern unsigned char random_stage(void);
extern void adv_choose_fighter(void *, int);
extern unsigned char stage_no;
extern void *player0_ptr, *player1_ptr;

/* A stage and two fighters for the fight of the attract mode. */
void adv_choose_match(void)
{
    stage_no = random_stage();
    adv_choose_fighter(player0_ptr, 0);
    adv_choose_fighter(player1_ptr, 1);
}
