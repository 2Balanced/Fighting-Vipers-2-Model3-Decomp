/* FUNC 0x57448 0x4C */
typedef struct {
    char *p;
    int n;
} Ent;

extern signed char D_58FD9F;
extern Ent D_2764EC[];
extern int F_57494(int, char *, float, float);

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
