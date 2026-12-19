/* FUNC 0x54AF8 0x78 */
/* RODATA 0xA25B4 */
typedef struct {
    char pad[0x2374];
    int f2374;
    int f2378;
    char pad2[0x3FBC];
    char f6338;
} Globals;

register Globals *g asm("r14");

extern char D_AB414[];
extern void F_53384(int);
extern void F_50DBC(int, char *, float);
extern void F_54544(int);
extern void F_51EC0(int, int);
extern void F_546F4(char *, int);

void F_54AF8(int a, int b)
{
    F_53384((short)a);
    F_50DBC(g->f2378, D_AB414, 0.033333335f);
    F_54544(g->f2378);
    F_51EC0(g->f2378, g->f2374);
    F_546F4(&g->f6338, b);
}
