/* FUNC 0x7103C 0x34 */
extern int *D_7511C, *D_75120;
extern int next_fighter(int *);

/* The next fighter for both sides. Nothing calls it. */
void next_fighters(void)
{
    next_fighter(D_7511C);
    next_fighter(D_75120);
}
