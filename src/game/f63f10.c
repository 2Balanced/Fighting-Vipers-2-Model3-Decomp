/* FUNC 0x63F10 0x48 */
typedef struct {
    char pad[0x90];
    unsigned char active;   /* 0x90 */
} Obj;

register Obj *cur asm("r12");

extern void F_64548(void);
extern void F_64504(int, int);
extern void F_62FB8(void);

void F_63F10(void)
{
    if (cur->active == 0) {
        F_64548();
        cur->active = 1;
    } else {
        F_64504(0x170, 0);
        F_62FB8();
    }
}
