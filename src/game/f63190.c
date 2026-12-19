/* FUNC 0x63190 0x64 */
/* RODATA 0xB19A8 */
typedef struct {
    char pad[0x7C];
    short v;          /* 0x7C */
} Obj;

typedef struct {
    char pad[0x90];
    float f;          /* 0x90 */
} Globals;

register Obj *cur asm("r12");
register Globals *g asm("r14");

extern int D_580E28;
extern void F_62F50(int, int);

void F_63190(int flags)
{
    if (flags & 0x01020000)
        return;
    if (cur->v > 0)
        return;
    if (flags & 0x4000)
        return;
    if (g->f < 1.6) {
        if (D_580E28 & 3)
            return;
        F_62F50(flags, 3);
    }
}
