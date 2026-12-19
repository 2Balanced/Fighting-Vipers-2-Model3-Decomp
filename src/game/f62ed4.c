/* FUNC 0x62ED4 0x7C */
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

extern Handler D_279724[];
extern void F_6457C(void);
extern unsigned char F_64780(unsigned char);

void F_62ED4(void)
{
    D_279724[cur->idx].f0(cur->obj);
    if (cur->obj & 4)
        D_279724[cur->idx].f1(cur->obj);
    F_6457C();
    g->b = F_64780(cur->flag);
}
