/* FUNC 0x621B0 0x6C */
typedef struct {
    char pad[4];
    void (*fn)(void);   /* 0x4 */
} Obj;

register Obj *cur asm("r12");
register int g asm("r14");
register int h asm("r15");

extern int D_75120, D_7511C;
extern void F_6221C(void);
extern void F_62404(void);

void F_621B0(void)
{
    int og, oh;

    og = g;
    g = D_75120;
    oh = h;
    h = D_7511C;
    F_6221C();
    g = og;
    h = oh;
    cur->fn = F_62404;
}
