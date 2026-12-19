/* FUNC 0x56D34 0x44 */
typedef struct {
    int a;
    char pad[0x350 - 4];
} Item;

typedef struct {
    char pad[4];
    void (*fn)(void);               /* 0x4 */
} Obj;

register Obj *cur asm("r12");

extern Item D_407368[2][11];
extern void F_56F4C(void);

void F_56D34(void)
{
    int i, j;

    for (i = 0; i < 2; i++)
        for (j = 10; j >= 0; j--)
            D_407368[i][j].a = 0;
    cur->fn = F_56F4C;
}
