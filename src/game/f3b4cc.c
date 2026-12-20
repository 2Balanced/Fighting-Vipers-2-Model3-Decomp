/* FUNC 0x3B4CC 0x34 */
extern void fill_word_block(void *, int, int);
extern char D_F10FA000[];

void F_3B4CC(void)
{
    fill_word_block(D_F10FA000, 0x800, 0x200020);
}
