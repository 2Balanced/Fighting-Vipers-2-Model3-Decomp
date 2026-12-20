/* FUNC 0x573F4 0x54 */
/* DATA 0x276414 */
typedef struct {
    char *p;
    int n;
} Ent;

extern signed char D_58FD9F;
extern int F_57494(int, char *, float, float);

extern char D_275118[];
extern char D_27540C[];
extern char D_2756DC[];
extern char D_275E98[];
extern char D_2762AC[];
extern char D_275B38[];
extern char D_275940[];
extern char D_27552C[];
extern char D_275F4C[];

/* What stops a fighter who flies out of the arena, by stage: the areas and how many there are. */
Ent D_276414[27] = {
    {0},
    {D_275118, 10},
    {D_27540C, 3},
    {D_2756DC, 17},
    {D_275E98},
    {D_2762AC, 10},
    {D_275B38, 18},
    {D_275940, 8},
    {D_27552C, 12},
    {0},
    {0},
    {0},
    {D_275F4C, 20},
};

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
