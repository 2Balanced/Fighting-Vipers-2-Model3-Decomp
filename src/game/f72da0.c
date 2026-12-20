/* FUNC 0x72DA0 0xB0 */
extern unsigned char D_580DFC, D_580DCC, D_580E08;
extern int D_580E00, D_580DEC, D_580DB0, D_580E10, D_580E0C;
extern int D_580DE4, D_580E18, D_580DC4;
extern short D_580DD2;
extern int D_580DF0, D_580DF8, D_580DE8, D_580E20;
extern int D_7511C, D_75120, D_274DB4;
extern char D_293754[];

/* Sets the film of the attract mode back to its start. */
void demo_init(void)
{
    D_580DFC = 0;
    D_580DCC = 0;
    D_580E00 = 0;
    D_580DEC = 0;
    D_580DB0 = 0;
    D_580E10 = 0;
    D_580E0C = 0;
    D_580DE4 = 0;
    D_580E18 = 0;
    D_580DC4 = 0;
    D_580DD2 = 1;
    D_580E08 = 0;
    D_580DF0 = (int)D_293754;
    D_580DF8 = D_7511C;
    D_580DE8 = D_75120;
    D_580E20 = D_274DB4;
}
