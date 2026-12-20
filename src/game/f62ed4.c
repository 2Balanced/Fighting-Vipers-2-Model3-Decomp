/* FUNC 0x62ED4 0x7C */
/* DATA 0x279724 */
typedef struct {
    void (*f0)(int);
    void (*f1)(int);
} Handler;

typedef struct {
    char pad[0x54];
    int obj;                              /* 0x54 */
    char pad1[0x5C - 0x58];
    int idx;                              /* 0x5C */
    char pad2[0x91 - 0x60];
    unsigned char flag;                   /* 0x91 */
} Obj;

typedef struct {
    char pad[0x2318];
    unsigned char b;                      /* 0x2318 */
} Globals;

register Obj *cur asm("r12");
register Globals *g asm("r14");

extern void F_6457C(void);
extern unsigned char F_64780(unsigned char);

extern void F_62FD8();
extern void F_6387C();
extern void F_6389C();
extern void F_6394C();
extern void F_63A08();
extern void F_63A3C();
extern void F_63AA0();
extern void F_63DC0();
extern void F_63CD0();
extern void F_63F10();
extern void F_63F58();
extern void F_64044();
extern void F_64120();
extern void F_64310();
extern void F_6435C();
extern void F_643C8();
extern void F_643F4();

/* The routines of the 32 kinds of objects: the first one runs always, the second one with bit 2 of
   the object's flags. */
Handler D_279724[] = {
    {F_62FD8, F_6387C},
    {F_62FD8, F_6389C},
    {F_62FD8, F_6394C},
    {F_62FD8, F_63A08},
    {F_62FD8, F_63A3C},
    {F_62FD8, F_63AA0},
    {F_62FD8, F_63DC0},
    {F_62FD8, F_63CD0},
    {F_62FD8, F_63F10},
    {F_62FD8, F_63F58},
    {F_62FD8, F_64044},
    {F_62FD8, F_64120},
    {F_62FD8, F_64310},
    {F_62FD8, F_6435C},
    {F_62FD8, F_643C8},
    {F_62FD8, F_643F4},
};

void F_62ED4(void)
{
    D_279724[cur->idx].f0(cur->obj);
    if (cur->obj & 4)
        D_279724[cur->idx].f1(cur->obj);
    F_6457C();
    g->b = F_64780(cur->flag);
}
