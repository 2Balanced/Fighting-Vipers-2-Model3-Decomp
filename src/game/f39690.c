/* FUNC 0x39690 0x64 */
typedef struct {
    int key;
    int (*fn)();
} Ent;

int F_39690(int a, int mask, Ent *list, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        if ((mask & list[i].key) == list[i].key) {
            list[i].fn(a);
            return 1;
        }
    return 0;
}
