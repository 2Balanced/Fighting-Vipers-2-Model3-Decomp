/* FUNC 0x60750 0x24 */
extern unsigned char D_279668[];
extern unsigned char D_27967C[];

/* Keeps the places of both cursors. Nothing calls it. */
void entry_keep_cursors(void)
{
    D_27967C[0] = D_279668[0];
    D_27967C[1] = D_279668[1];
}
