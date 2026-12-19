/* FUNC 0x6D5AC 0x58 */
extern unsigned char D_580D74;
extern int D_580EA4;
extern int D_2924E4[];
extern unsigned char D_2924FC;

void F_6D5AC(void)
{
    if (D_580EA4 & D_2924E4[D_580D74])
        D_580D74++;
    else
        D_580D74 = 0;
    if (D_580D74 == 6)
        D_2924FC = 1;
}
