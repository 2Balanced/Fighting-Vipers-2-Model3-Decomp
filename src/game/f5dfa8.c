/* FUNC 0x5DFA8 0x68 */
extern char D_B106C[];
extern int F_3DD5C();
extern void F_3C384(char *, short, short, short);

void F_5DFA8(short a, short b)
{
    char buf[16];
    unsigned short u = b;
    short n = u;

    if (b >= 1 && b <= 0x3e) {
        F_3DD5C(buf, D_B106C, (unsigned short)a);
        F_3C384(buf, n, 1, 4);
    }
}
