/* FUNC 0x7245C 0x40 */
extern unsigned char D_58FDB4, D_58FDB5, D_58FDB0;
extern int D_274654, D_5819F8, D_580DAC;

/* Sets up the ending. */
void ending_init(void)
{
    D_58FDB4 = 0;
    D_58FDB5 = 1;
    D_58FDB0 = 1;
    D_274654 = 0xF00;
    D_580DAC = D_5819F8;
}
