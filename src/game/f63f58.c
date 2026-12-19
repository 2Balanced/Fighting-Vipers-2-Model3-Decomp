/* FUNC 0x63F58 0xEC */
typedef struct {
    char pad0[0x72];
    short h72;                     /* 0x72 */
} Obj;

typedef struct {
    char pad0[0x1A75];
    unsigned char b1A75;           /* 0x1A75 */
} Globals2;

register Obj *cur asm("r12");
register Globals2 *g2 asm("r15");

extern unsigned char F_6475C(void);
extern void F_64548(void);
extern void F_62FB8(void);
extern void F_64504(int, int);
extern void F_62F50(int, int);

void F_63F58(unsigned int flags)
{
    if (flags & 0x1020)
        goto fail;
    if (!(flags & 0x4000))
        goto fail;
    if (!(flags & 0x8000)) {
fail:
        F_62FB8();
        return;
    }
    F_64548();
    if (flags & 0x40) {
        F_62F50(flags, 1);
        return;
    }
    switch (g2->b1A75) {
    case 2: case 5: case 6:
        cur->h72 = 0x172;
        F_64504(0x172, 0);
        break;
    case 0:
        if (cur->h72 == 0x172) {
            cur->h72 = 0x172;
            F_64504(0x172, 0);
        } else if (!(F_6475C() & 3)) {
            cur->h72 = 0x172;
            F_64504(0x172, 0);
        } else {
            cur->h72 = 0x170;
            F_64504(0x170, 0);
        }
        break;
    default:
        cur->h72 = 0x170;
        F_64504(0x170, 0);
        break;
    }
}
