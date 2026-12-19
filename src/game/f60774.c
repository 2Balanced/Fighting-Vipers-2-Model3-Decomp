/* FUNC 0x60774 0x24 */
typedef struct {
    char pad[8];
    signed char f;    /* 0x8 */
} Obj;

register Obj *cur asm("r12");

extern int D_581408;
extern int D_279688[];

void F_60774(void)
{
    D_279688[cur->f] = D_581408;
}
