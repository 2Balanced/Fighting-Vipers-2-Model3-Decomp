/* FUNC 0x330AC 0x24 */
extern int database_load(int, int);

/* Loads the nodes of a file of models. */
int database_load_nodes(int x)
{
    return database_load(x, 1);
}
