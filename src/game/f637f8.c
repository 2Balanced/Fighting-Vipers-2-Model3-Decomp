/* FUNC 0x637F8 0x84 */
typedef struct {
    char pad[0xAC];
    unsigned char bAC;
} Obj;

typedef struct {
    char pad[0x6C];
    int f6C;
    char pad2[0x19E0 - 0x70];
    int f19E0;
} G14;

typedef struct {
    char pad[0x6C];
    int f6C;
} G15;

register Obj *cur asm("r12");
register G14 *g14 asm("r14");
register G15 *g15 asm("r15");

extern int F_6475C(void);
extern int F_62F50(int, int);

int F_637F8(int v)
{
    if (!(v & 0x2000000))
        return v;
    if (!(g15->f6C & 2) && (g14->f6C & 0x20000000) &&
        (g14->f19E0 & 0x840000) == 0x840000) {
        if ((unsigned char)F_6475C() < cur->bAC)
            v = F_62F50(v, 15);
    }
    return v;
}
