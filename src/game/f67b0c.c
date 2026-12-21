/* FUNC 0x67B0C 0xC */
extern int view_lod;

/* Which entry of the table of the levels of detail the next node uses. Nothing calls it. */
void view_set_lod(int v)
{
    view_lod = v;
}
