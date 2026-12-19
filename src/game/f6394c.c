/* FUNC 0x6394C 0xBC */
/* RODATA 0xB19F8 */
typedef struct {
    char pad[0x90];
    float f90;                          /* 0x90 */
} Globals;

typedef struct {
    char pad[0x60];
    int w60;                            /* 0x60 */
    char pad1[0x90 - 0x64];
    unsigned char b90;                  /* 0x90 */
    char pad2[0xA8 - 0x91];
    unsigned char bA8;                  /* 0xA8 */
} Obj;

register Globals *g asm("r14");
register Obj *cur asm("r12");

extern unsigned char F_6475C(void);
extern void F_64548(void);
extern void F_62FB8(void);
extern void F_64504(int, int);
extern void F_62F50(int, int);

void F_6394C(int flags)
{
    float v;
    unsigned char r;

    if (cur->b90 != 0) {
        v = g->f90;
        if ((flags & 0x4000) || v < 2.0 || (cur->w60 & 1)) {
            F_64548();
            F_62FB8();
        } else if (v < 2.4) {
            r = F_6475C();
            if (r < cur->bA8) {
                F_64548();
                F_62F50(flags, 5);
            }
        }
    } else {
        F_64504(0x294, 0);
        cur->b90 = 1;
    }
}
