/* FUNC 0x52D78 0x28 */
/* Takes `count` 16-byte entries from a pool: returns the first, moves the
   pool's next-free index on. */
typedef struct {
    int w[4];
} Entry;

extern int *D_580D10;       /* next free index */
extern Entry *D_580CF8;     /* the pool */

Entry *F_52D78(int count)
{
    int n = *D_580D10;
    Entry *e = D_580CF8 + n;

    *D_580D10 = n + count;
    return e;
}
