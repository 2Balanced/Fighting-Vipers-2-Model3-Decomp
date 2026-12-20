/* FUNC 0x72018 0x84 */
extern unsigned int D_580EA4, D_5813F0;
extern unsigned int *D_75108, *D_7510C;
extern void credit_join(int);

/* Start of the player who isn't playing: joins. */
void start_button_take(void)
{
    unsigned int a = D_580EA4;
    unsigned int b = D_5813F0;

    if ((a & 0x10) && !(b & 0x20000000) && !(*D_75108 & 0xe))
        credit_join(1);
    else if ((a & 0x20) && !(b & 0x10000000) && !(*D_7510C & 0xe))
        credit_join(2);
}
