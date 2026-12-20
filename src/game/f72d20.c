/* FUNC 0x72D20 0x80 */
extern void copy_word_block(char *, char *, int);
extern char D_591E18[];
extern char D_4837E0[];

void F_72D20(signed char a, signed char b)
{
    if (!a) {
        copy_word_block(D_4837E0 + b * 0x1C200, D_591E18, 0x7080);
    } else {
        copy_word_block(D_591E18, D_4837E0 + b * 0x1C200, 0x7080);
    }
}
