/* FUNC 0x63140 0x50 */
/* RODATA 0xB19A0 */
typedef struct {
    char pad[0x90];
    float field;
} Globals;

register Globals *g asm("r14");
extern void F_62F50(int, int);

void F_63140(int flags)
{
    if (flags & 0x01020000) return;
    if (g->field >= 2.0) {
        if (flags & 0x4000) return;
        F_62F50(flags, 2);
    }
}
