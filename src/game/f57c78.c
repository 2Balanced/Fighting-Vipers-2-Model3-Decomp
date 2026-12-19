/* FUNC 0x57C78 0x44 */
extern int *D_75128, *D_7511C;
extern void F_57D00(int *);

void F_57C78(void)
{
    if ((*D_75128 | *D_7511C) & 1)
        F_57D00(D_7511C);
}
