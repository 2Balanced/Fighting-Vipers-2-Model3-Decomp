/* FUNC 0x69FC8 0x64 */
/* RODATA 0xB24F4 */
extern unsigned char D_58FD9B;
extern unsigned char D_580B48;
extern unsigned int D_58FD54;
extern float D_580B70;

extern void F_3B5E4();
extern void F_6A02C();
extern void bookkeep_save_rankings();

void F_69FC8(void)
{
    D_58FD9B = 2;
    D_580B48 = D_580B48 - 1;
    D_58FD54 = 0x80;
    D_580B70 = -0.5f;
    F_3B5E4();
    F_6A02C();
    bookkeep_save_rankings();
}
