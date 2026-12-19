/* FUNC 0x54718 0x84 */
extern void F_1FC0(void);
extern void F_213C(void);
extern void F_81F4(short);
extern void F_21C0(void *);
extern void F_20D4(void *);
extern void F_201C(void);

void F_54718(void *a, void *b, short c)
{
    int i;

    F_1FC0();
    F_213C();
    F_81F4(c);
    for (i = 0; i <= 27; i++, a += 0x30, b += 0x30) {
        F_1FC0();
        F_21C0(a);
        F_20D4(b);
        F_201C();
    }
    F_201C();
}
