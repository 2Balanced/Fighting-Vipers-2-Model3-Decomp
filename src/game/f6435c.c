/* FUNC 0x6435C 0x6C */
typedef struct {
    char pad[0x60];
    int flags;                          /* 0x60 */
    char pad2[0xAE - 0x64];
    unsigned char b;                    /* 0xAE */
} Obj;

register Obj *cur asm("r12");

extern int D_580E28;
extern void F_62FB8(void);
extern unsigned char F_6475C(void);
extern void F_64504(int, int);

/* Without bit 0x40000 in a: F_62FB8. With it, for an object with flag 1
   whose F_6475C is below b: F_64504 with 0x291 or 1 by D_580E28 bit 0.
   Two calls, merged by the jump optimizer: a ?: or an if/else setting one
   value is turned into masks (neg, andi., ori) instead of the branch. */
void F_6435C(int a)
{
    if (!(a & 0x40000)) {
        F_62FB8();
    } else if (cur->flags & 1) {
        if (F_6475C() < cur->b) {
            if (D_580E28 & 1)
                F_64504(0x291, 0);
            else
                F_64504(1, 0);
        }
    }
}
