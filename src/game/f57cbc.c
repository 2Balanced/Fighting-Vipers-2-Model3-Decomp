/* FUNC 0x57CBC 0x44 */
extern int *D_75120, *D_75128;
extern void F_57D00(int *);

void F_57CBC(void)
{
    int *p = D_75120;

    if ((*D_75128 | *p) & 1)
        F_57D00(p);
}
