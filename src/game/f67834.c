/* FUNC 0x67834 0x40 */
extern int D_5810C0;
extern void pmg_close_node(void);
extern void pmg_open_node(void);

void F_67834(void)
{
    if (D_5810C0 < 0)
        pmg_close_node();
    else
        D_5810C0 |= 0x80000000;
    pmg_open_node();
}
