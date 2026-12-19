/* FUNC 0x556DC 0x9C */
/* RODATA 0xA2600 */
typedef struct {
    char pad[0x5D6C];
    char r5D6C[0x5D78 - 0x5D6C];
    char r5D78[0x5D84 - 0x5D78];
    char r5D84[0x5D90 - 0x5D84];
    char r5D90[0x5D9C - 0x5D90];
    char r5D9C[0x5DA8 - 0x5D9C];
    char r5DA8[0x5DB4 - 0x5DA8];
    unsigned char b5DB4;
    unsigned char b5DB5;
    unsigned char b5DB6;
    unsigned char b5DB7;
    unsigned char b5DB8;
    unsigned char b5DB9;
} Globals;

typedef struct {
    char pad[0x74];
    float a;      /* 0x74 */
    float b;      /* 0x78 */
} Obj;

register Globals *g asm("r14");

extern Obj *D_75124;
extern int F_46F68();

void F_556DC(void)
{
    int zero = 0;

    F_46F68(&g->r5DA8);
    F_46F68(&g->r5D6C);
    F_46F68(&g->r5D78);
    F_46F68(&g->r5D84);
    F_46F68(&g->r5D90);
    F_46F68(&g->r5D9C);
    g->b5DB9 = zero;
    g->b5DB4 = zero;
    g->b5DB5 = zero;
    g->b5DB6 = zero;
    g->b5DB7 = zero;
    g->b5DB8 = zero;
    D_75124->b = 0.0f;
    D_75124->a = 0.0f;
}
