/* FUNC 0x635FC 0x90 */
/* RODATA 0xB19E8 */
typedef struct {
    char pad[0x90];
    float speed;
} Globals;

typedef struct {
    char pad[0xAB];
    unsigned char type;
} Obj;

register Globals *g asm("r14");
register Obj *cur asm("r12");

extern unsigned char F_6475C(void);
extern int F_62F50(int, int);

int F_635FC(int flags)
{
    unsigned int v;
    unsigned char limit;

    if (!(flags & 0x8000))
        return flags;
    if (flags & 0x20000)
        return flags;
    if (g->speed > 2.4)
        return flags;
    if (flags & 0x4000) {
        v = F_6475C();
        limit = cur->type;
    } else {
        v = F_6475C();
        limit = cur->type >> 2;
    }
    if (v < limit)
        flags = F_62F50(flags, 10);
    return flags;
}
