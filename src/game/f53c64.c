/* FUNC 0x53C64 0x64 */
typedef struct {
    char pad0[8];
    int list;                       /* 0x8 */
    int other;                      /* 0xC */
    char pad10[4];
    int count;                      /* 0x14 */
} Obj;

typedef struct {
    int a;
    int b;
    int c;
    int d;
    int e;
    int f;
} E;

extern int D_580D10, D_580CF8;
extern E D_FF980008[];
extern void F_53E08(int, int, int, E *);

void F_53C64(Obj *o, unsigned short n)
{
    E *e;

    o->list = 0;
    D_580D10 = &o->list;
    D_580CF8 = o->other;
    e = D_FF980008;
    F_53E08(0, 4, o->count, &e[n - 1]);
}
