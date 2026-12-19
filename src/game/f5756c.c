/* FUNC 0x5756C 0x34 */
typedef struct {
    char pad[4];
    void (*fn)(void);
} Obj;
register Obj *cur asm("r12");

extern int D_7511C;
extern void F_575D4(int);
extern void F_57C78(void);

void F_5756C(void)
{
    F_575D4(D_7511C);
    cur->fn = F_57C78;
}
