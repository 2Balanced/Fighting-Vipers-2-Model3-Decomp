/* FUNC 0x53A8C 0x44 */
typedef struct {
    char pad0[0x237C];
    int f237c;                      /* 0x237C */
    char pad2380[0x5FB8 - 0x2380];
    unsigned short f5fb8;           /* 0x5FB8 */
} G;

register G *g asm("r14");

typedef struct { char b[0x18]; } E;

extern E D_FF980008[];
extern void F_53E08(int, int, int, E *);

/* The table is named through a local pointer: with the array itself the
   compiler folds the -1 into its address. */
void F_53A8C(void)
{
    E *e = D_FF980008;

    F_53E08(0x21, 2, g->f237c, &e[g->f5fb8 - 1]);
}
