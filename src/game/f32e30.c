/* FUNC 0x32E30 0x38 */
extern int lod_table[];
extern unsigned int lod_count;

/* Notes the table of the levels of detail (lod_table). */
void database_read_lods(int *src, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        lod_table[i] = src[i];
    lod_count = n;
}
