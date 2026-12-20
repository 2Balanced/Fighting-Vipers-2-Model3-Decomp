/* FUNC 0x6D294 0x64 */
extern signed char D_12054E;

/* DIFFICULTY: one of five, the next one or the one before. */
void change_difficulty(signed char a)
{
    signed char v = D_12054E;

    if (a != 0) {
        v++;
        if (v >= 5)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 4;
    }
    D_12054E = v;
}
