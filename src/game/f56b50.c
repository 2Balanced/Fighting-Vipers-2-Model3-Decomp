/* FUNC 0x56B50 0xA0 */
extern int D_580D44;
extern int D_FFDC5000;
extern void F_7B4C(int);
extern void F_A0E8(void);
extern void F_56814(int);

typedef struct {
    int a;
    int b;
} Slot;
extern Slot D_FFDCB000[];

/* Between F_7B4C(1) and F_7B4C(3), with D_580D44 = 0x10000: walks the
   D_FFDC5000 entries of D_FFDCB000 and hands each occupied slot's index to
   F_56814. The count is read into a local before F_A0E8 because the code
   loads it there and keeps it across the calls. */
void F_56B50(void)
{
    int i, n;

    F_7B4C(1);
    D_580D44 = 0x10000;
    n = D_FFDC5000;
    F_A0E8();
    for (i = 0; i < n; i++)
        if (D_FFDCB000[i].a)
            F_56814(i);
    F_7B4C(3);
}
