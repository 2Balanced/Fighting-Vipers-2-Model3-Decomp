/* FUNC 0x67874 0x38 */
extern unsigned int D_5810C0;
extern char D_581160[];
extern void mtx_store(void *);

/* The next node gets the current matrix as its view. */
void view_set_matrix(void)
{
    D_5810C0 |= 0x0A000000;
    mtx_store(&D_581160);
}
