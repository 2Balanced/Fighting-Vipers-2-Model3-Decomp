/* FUNC 0x63A08 0x34 */
typedef struct {
    char pad[0x7C];
    short f7C;
} Obj;

register Obj *cur asm("r12");

extern void F_64504(int, int);
extern void F_62FB8(void);

void F_63A08(void)
{
    cur->f7C = 0x40;
    F_64504(0x296, 0);
    F_62FB8();
}
