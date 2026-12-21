/* FUNC 0x603D4 0x4C */
extern int *entry1_ptr, *entry2_ptr;
extern unsigned char who_plays;

/* Notes who plays: 1 the first player, 2 the second, 3 both. */
void note_who_plays(void)
{
    int v = *entry1_ptr;

    who_plays = 0;
    if (v & 6)
        who_plays = 1;
    if (*entry2_ptr & 6)
        who_plays += 2;
}
