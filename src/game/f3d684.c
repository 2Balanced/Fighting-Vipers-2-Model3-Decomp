/* FUNC 0x3D684 0x40 */
extern void fill_word_block(void *, int, int);
extern char D_F1000000[];
extern int D_F110003C;

void F_3D684(void)
{
    fill_word_block(D_F1000000, 0x10, 0xF0F0F0F);
    D_F110003C = 0;
}
