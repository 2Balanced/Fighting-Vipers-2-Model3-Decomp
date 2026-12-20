/* FUNC 0x67874 0x38 */
extern unsigned int D_5810C0;
extern char D_581160[];
extern void mtx_store(void *);

void F_67874(void)
{
    D_5810C0 |= 0x0A000000;
    mtx_store(&D_581160);
}
