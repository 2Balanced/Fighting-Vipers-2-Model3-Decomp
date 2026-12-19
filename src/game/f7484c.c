/* FUNC 0x7484C 0x44 */
extern void F_74750(int);

void F_7484C(int type)
{
    if (type == 0)
        F_74750(0x90);
    else {
        if (type != 1)
            F_74750(0x90);
        F_74750(0x98);
    }
}
