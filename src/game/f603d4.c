/* FUNC 0x603D4 0x4C */
extern int *D_75108, *D_7510C;
extern unsigned char D_58145A;

/* Notes who plays: 1 the first player, 2 the second, 3 both. */
void note_who_plays(void)
{
    int v = *D_75108;

    D_58145A = 0;
    if (v & 6)
        D_58145A = 1;
    if (*D_7510C & 6)
        D_58145A += 2;
}
