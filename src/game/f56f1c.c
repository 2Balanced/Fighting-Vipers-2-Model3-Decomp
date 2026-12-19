/* FUNC 0x56F1C 0x30 */
typedef struct {
    int value;
    char pad[0x34C];
} Element;

typedef struct {
    char pad[8];
    signed char index;
} Context;

register Context *g asm("r14");
extern Element D_407368[][11];

void F_56F1C(void)
{
    int idx = g->index;
    int i;

    for (i = 10; i >= 0; i--)
        D_407368[idx][i].value = 0;
}
