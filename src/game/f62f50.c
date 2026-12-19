/* FUNC 0x62F50 0x1C */
typedef struct {
    char pad0[0x54];
    unsigned int f54;       /* 0x54 */
    char pad1[4];
    unsigned int f5c;       /* 0x5C */
    char pad2[0x30];
    unsigned char f90;      /* 0x90 */
} Obj;

register Obj *cur asm("r12");

void F_62F50(unsigned int a, unsigned int b)
{
    cur->f54 = (a & ~2) | 4;
    cur->f5c = b;
    cur->f90 = 0;
}
