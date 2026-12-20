/* FUNC 0x6A924 0x50 */
extern unsigned char D_58FD9B;
extern int D_58FD54;
extern unsigned char D_580B48;

extern void F_3B5E4(void);
extern void F_6A974(void);
extern void bookkeep_save_rankings(void);

void F_6A924(void)
{
    D_58FD9B = 2;
    D_58FD54 = 0x80;
    D_580B48--;
    F_3B5E4();
    F_6A974();
    bookkeep_save_rankings();
}
