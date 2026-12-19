/* FUNC 0x575A0 0x34 */
typedef struct {
    char pad[4];
    void (*fn)(void);
} Obj;

register Obj *cur asm("r12");

extern int D_75120;
extern void F_575D4(int);
extern void F_57CBC(void);

void F_575A0(void)
{
    F_575D4(D_75120);
    cur->fn = F_57CBC;
}
