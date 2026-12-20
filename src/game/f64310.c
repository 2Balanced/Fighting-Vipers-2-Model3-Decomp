/* FUNC 0x64310 0x4C */
/* RODATA 0xB1972 */
typedef struct {
    char pad[0x60];
    int flags;                      /* 0x60 */
} Obj;

register Obj *cur asm("r12");

extern int D_580E28;
extern void F_64504(unsigned short, int);
extern void F_62FB8(void);

/* Eight numbers for F_64504; the frame counter picks one. */
const unsigned short D_B1972[] = {624, 641, 646, 632, 642, 643, 645, 637};

void F_64310(void)
{
    if (cur->flags & 1) {
        F_64504(D_B1972[D_580E28 & 7], 0);
        F_62FB8();
    }
}
