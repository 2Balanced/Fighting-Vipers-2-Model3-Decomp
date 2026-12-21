/* FUNC 0x6D294 0x64 */
extern signed char difficulty;

/* DIFFICULTY: one of five, the next one or the one before. */
void change_difficulty(signed char a)
{
    signed char v = difficulty;

    if (a != 0) {
        v++;
        if (v >= 5)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 4;
    }
    difficulty = v;
}
