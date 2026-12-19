/* FUNC 0x747AC 0x5C */
extern int F_74750(int);

void F_747AC(int x)
{
    if (x == 0) {
        F_74750(0x1f);
        F_74750(0x3f);
    } else {
        if (x != 1) {
            F_74750(0x1f);
            F_74750(0x3f);
        }
        F_74750(0x5f);
        F_74750(0x7f);
    }
}
