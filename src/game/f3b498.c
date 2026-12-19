/* FUNC 0x3B498 0x34 */
/* F_2034C returns nothing: declared int, the call is scheduled differently. */
extern short D_30EDCC[];
extern void F_2034C(void *, int, int);

void F_3B498(void)
{
    F_2034C(D_30EDCC, 0x800, 0x200020);
}
