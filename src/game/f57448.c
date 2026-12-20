/* FUNC 0x57448 0x4C */
/* RODATA 0xB0EA8 */
/* DATA 0x2764EC */
typedef struct {
    char *p;
    int n;
} Ent;

extern signed char D_58FD9F;
extern int F_57494(int, char *, float, float);

extern char D_275280[];
extern char D_275478[];
extern char D_275940[];
extern char D_275F4C[];
extern char D_276414[];
extern char D_275DC0[];
extern char D_275A60[];
extern char D_2756DC[];
extern char D_27621C[];

/* What such a fighter knocks down, by stage: the areas and how many there are. */
Ent D_2764EC[27] = {
    {0},
    {D_275280, 11},
    {D_275478, 5},
    {D_275940},
    {D_275F4C},
    {D_276414},
    {D_275DC0, 6},
    {D_275A60, 6},
    {D_2756DC},
    {0},
    {0},
    {0},
    {D_27621C, 4},
};

/* The names of the shapes, which nothing uses. */
char *D_2765C4[] = {"ball", "xy", "yz", "xz"};

/* x, y pass on to F_57494 in f1 and f2 untouched; F_57310 stores the result,
   which is F_57494's (r3 is left as it is when n <= 0). */
int F_57448(float x, float y)
{
    int i = D_58FD9F;
    int n = D_2764EC[i].n;
    char *p = D_2764EC[i].p;

    if (n > 0)
        return F_57494(n, p, x, y);
}
