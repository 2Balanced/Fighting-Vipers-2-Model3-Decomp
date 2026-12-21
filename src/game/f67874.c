/* FUNC 0x67874 0x38 */
extern unsigned int pmg_flags;
extern char view_mtx[];
extern void mtx_store(void *);

/* The next node gets the current matrix as its view. */
void view_set_matrix(void)
{
    pmg_flags |= 0x0A000000;
    mtx_store(&view_mtx);
}
