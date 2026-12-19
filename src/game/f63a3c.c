/* FUNC 0x63A3C 0x64 */
typedef struct {
    char pad[0x4C];
    unsigned char mode;              /* 0x4C */
    char pad2[0xBA - 0x4D];
    unsigned char other;             /* 0xBA */
} Globals;

typedef struct {
    char pad[0x60];
    int flags;                       /* 0x60 */
} Obj;

register Globals *g asm("r14");
register Obj *cur asm("r12");

extern unsigned short D_846E8[];
extern int F_6475C(void);
extern void F_64504(unsigned short, int);
extern void F_62FB8(void);

void F_63A3C(void)
{
    if (g->mode != 11) {
        F_62FB8();
    } else if (g->other <= 3 && (cur->flags & 1)) {
        F_64504(D_846E8[F_6475C() & 7], 0);
    }
}
