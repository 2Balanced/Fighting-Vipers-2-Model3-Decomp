/* FUNC 0x54A88 0x70 */
/* RODATA 0xA25B0 */
typedef struct {
    char pad0[0x2374];
    int f2374;                 /* 0x2374 */
    int f2378;                 /* 0x2378 */
    char pad1[0x6338 - 0x237C];
    char f6338;                /* 0x6338 */
} Globals;

register Globals *g asm("r14");

extern void F_53384(int);
extern void F_50DBC(int, float, char *);
extern void F_51EC0(int, int);
extern void F_546F4(char *, char *);
extern char D_AB414[];

void F_54A88(short a, char *b)
{
    F_53384(a);
    F_50DBC(g->f2378, 0.033333335f, D_AB414);
    F_51EC0(g->f2378, g->f2374);
    F_546F4(&g->f6338, b);
}
