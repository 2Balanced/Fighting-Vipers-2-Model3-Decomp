/* FUNC 0x6368C 0x70 */
typedef struct {
    char pad[0xAF];
    unsigned char n;               /* 0xAF */
} Obj;

typedef struct {
    char pad[0x6054];
    unsigned char c;               /* 0x6054 */
} Globals;

register Obj *cur asm("r12");
register Globals *g asm("r14");

extern unsigned char F_6475C(void);
extern int F_62F50(int, int);

int F_6368C(int x)
{
    if (!(x & 0x800000))
        return x;
    if (!(x & 0x400000)) {
        x |= 0x400000;
        if (g->c <= 1) {
            if (F_6475C() < cur->n)
                x = F_62F50(x, 0xB);
        }
    }
    return x;
}
