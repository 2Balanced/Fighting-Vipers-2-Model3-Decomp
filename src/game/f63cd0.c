/* FUNC 0x63CD0 0xF0 */
/* RODATA 0xB1A10 */
typedef struct {
    char pad0[0x60];
    unsigned int w60;              /* 0x60 */
    char pad64[0x90 - 0x64];
    unsigned char b90;             /* 0x90 */
    char pad91[0x94 - 0x91];
    signed char c94;               /* 0x94 */
    char pad95[0xAA - 0x95];
    unsigned char bAA;             /* 0xAA */
} Obj;

typedef struct {
    char pad0[0x7C];
    unsigned int w7C;              /* 0x7C */
    char pad80[0x90 - 0x80];
    float f90;                     /* 0x90 */
} Globals;

register Obj *cur asm("r12");
register Globals *g asm("r14");

extern unsigned char F_6475C(void);
extern void F_64548(void);
extern void F_62FB8(void);
extern void F_64504(int, int);
extern void F_62F50(int, int);

void F_63CD0(unsigned int flags)
{
    float x;

    if (cur->b90) {
        x = g->f90;
        if (x > 2.4) {
            F_62FB8();
            F_64548();
        } else if ((flags & 0x10000) || (x < 1.8 && (g->w7C & 0xC3000000))) {
            F_62F50(flags, 6);
            F_64548();
        } else if ((flags & 0x4000) && cur->c94 > 5 && F_6475C() < cur->bAA) {
            F_62F50(flags, 9);
            F_64548();
        } else if (cur->w60 & 1) {
            F_62FB8();
        }
    } else {
        F_64504(0x294, 0);
        cur->b90 = 1;
    }
}
