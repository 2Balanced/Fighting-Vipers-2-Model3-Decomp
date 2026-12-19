/* FUNC 0x507CC 0x24 */
/* RODATA 0xA2374 */
typedef struct {
    char pad[0xC];
    short a;        /* 0xC */
    float b;        /* 0x10 */
    char pad2[4];
    float c;        /* 0x18 */
} Obj;

register Obj *g asm("r14");
register Obj *cur asm("r12");

void F_507CC(float x, Obj *o, short y)
{
    g = o;
    g->b = x;
    g->a = y;
    cur = g;
    g->c = 0.0f;
}
