/* FUNC 0x549CC 0xBC */
typedef struct {
    short a;                                  /* 0x0 */
    short b;                                  /* 0x2 */
    char pad4[0x1A];
    short c;                                  /* 0x1E */
    char pad20[0xE];
    short d;                                  /* 0x2E */
    char pad30[0x42];
    short e;                                  /* 0x72 */
} Info;

typedef struct {
    char pad[0x540];
} Rec;

typedef struct {
    char pad0[0x8C];
    Info *info;                               /* 0x8C */
    char pad90[0x22E8];
    void *p2378;                              /* 0x2378 */
    char pad237C[0x554];
    Rec rec[10];                              /* 0x28D0 */
} Globals;

register Globals *g asm("r14");

extern void F_52B08(void *, int);
extern void F_54A88(short, void *);
extern void F_54AF8(short, void *);

void F_549CC(void)
{
    Info *i = g->info;

    F_52B08(g->p2378, 0);
    F_54A88(i->a, &g->rec[0]);
    F_54AF8(i->a, &g->rec[5]);
    F_54A88(i->b, &g->rec[1]);
    F_54AF8(i->b, &g->rec[6]);
    F_54A88(i->d, &g->rec[2]);
    F_54AF8(i->d, &g->rec[7]);
    F_54A88(i->c, &g->rec[3]);
    F_54AF8(i->c, &g->rec[8]);
    F_54A88(i->e, &g->rec[4]);
    F_54AF8(i->e, &g->rec[9]);
}
