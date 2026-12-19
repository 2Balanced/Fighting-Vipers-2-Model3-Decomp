/* FUNC 0x380F4 0x10 */
typedef struct {
    char pad[4];
    void (*fn)(void);   /* 0x4 */
} Obj;

register Obj *cur asm("r12");

extern void F_38104(void);

void F_380F4(void)
{
    cur->fn = F_38104;
}
