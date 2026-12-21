/* FUNC 0x60750 0x24 */
extern unsigned char entry_cursors[];
extern unsigned char entry_kept_cursors[];

/* Keeps the places of both cursors. Nothing calls it. */
void entry_keep_cursors(void)
{
    entry_kept_cursors[0] = entry_cursors[0];
    entry_kept_cursors[1] = entry_cursors[1];
}
