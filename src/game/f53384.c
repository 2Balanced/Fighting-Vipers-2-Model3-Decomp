/* FUNC 0x53384 0xA0 */
typedef struct {
    char pad0[0x2378];
    int f2378;                      /* 0x2378 */
    char pad237C[0x2384 - 0x237C];
    int f2384;                      /* 0x2384 */
} G;

register G *g asm("r14");

typedef struct { char b[0x18]; } E;

extern char D_30E074[], D_30E078[], D_30E07C[];
extern E D_FF980008[];
extern void F_53E08(int, int, int, E *);
extern int stopwatch1_read();
extern int stopwatch1_start();

void F_53384(int n)
{
    g->f2384 = 0;
    stopwatch1_read(D_30E074);
    stopwatch1_start();
    stopwatch1_read(D_30E078);
    stopwatch1_start();
    {
        /* named through a local pointer here, so the table address is
           built at the point of use and the -1 stays in the index */
        E *e = D_FF980008;

        F_53E08(0, 0x40, g->f2378, &e[n - 1]);
    }
    stopwatch1_read(D_30E07C);
    stopwatch1_start();
}
