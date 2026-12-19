/* FUNC 0x5BA8C 0x64 */
extern unsigned char D_58FD98;
extern void *D_7511C, *D_75120;
extern void F_3C6AC(void);
extern void F_3D164(void *, void *);

/* In modes 6 and 7: F_3C6AC, then F_3D164 with the two pointers read before
   the test. A switch with the two cases is two compares (> 7, < 6); an
   && of the same tests folds into one range check. */
void F_5BA8C(void)
{
    void *a = D_7511C;
    void *b = D_75120;

    switch (D_58FD98) {
    case 6:
    case 7:
        F_3C6AC();
        F_3D164(a, b);
        break;
    }
}
