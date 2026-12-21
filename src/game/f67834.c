/* FUNC 0x67834 0x40 */
extern int pmg_flags;
extern void pmg_close_node(void);
extern void pmg_open_node(void);

/* Puts the changed settings into a new node: all models drawn from here on belong to it. */
void pmg_new_node(void)
{
    if (pmg_flags < 0)
        pmg_close_node();
    else
        pmg_flags |= 0x80000000;
    pmg_open_node();
}
