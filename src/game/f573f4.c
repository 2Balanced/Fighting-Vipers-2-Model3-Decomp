/* FUNC 0x573F4 0x54 */
typedef struct {
    char *p;
    int n;
} Ent;

extern signed char D_58FD9F;
extern Ent D_276414[];
extern int F_57494(int, char *, float, float);

/* x, y pass on to F_57494 in f1 and f2 untouched. */
int F_573F4(float x, float y)
{
    int i = D_58FD9F;
    int n = D_276414[i].n;
    char *p = D_276414[i].p;

    if (n <= 0)
        return -1;
    return F_57494(n, p, x, y);
}
