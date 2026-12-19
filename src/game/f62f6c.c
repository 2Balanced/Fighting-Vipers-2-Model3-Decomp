/* FUNC 0x62F6C 0x4C */
typedef struct {
    char pad[0x7E];
    short a;    /* 0x7E */
    short b;    /* 0x80 */
    short c;    /* 0x82 */
} Obj;

typedef struct {
    char pad[0xE8];
    int flags;  /* 0xE8 */
} Globals;

register Obj *cur asm("r12");
register Globals *g asm("r15");

extern void F_62FB8(void);
extern void F_64548(void);

int F_62F6C(void)
{
    if (g->flags & 0x2007) {
        cur->a = 0;
        cur->b = 0;
        cur->c = 0;
        F_62FB8();
        F_64548();
        return 1;
    }
    return 0;
}
