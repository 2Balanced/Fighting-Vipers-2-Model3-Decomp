/* FUNC 0x33088 0x24 */
extern int database_load(int, int);

/* Loads the tables of a file of models. */
int database_load_tables(int a)
{
    return database_load(a, 0);
}
