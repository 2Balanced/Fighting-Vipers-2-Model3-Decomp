/* FUNC 0x53D58 0xA4 */
typedef struct Obj {
    char pad[0x78];
    struct Obj *next;              /* 0x78 */
} Obj;

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad[0x61E8 - 0x4];
    float x;                       /* 0x61E8 */
    float y;                       /* 0x61EC */
    float z;                       /* 0x61F0 */
} Globals;

register Globals *g asm("r14");

extern void mtx_push(void);
extern void F_51D88(Obj *, float);
extern void mtx_pop(void);

void F_53D58(Obj *o, int mode, float v)
{
    register float a asm("61"), b asm("62"), c asm("63");

    mtx_push();
    F_51D88(o, v);
    o = o->next;
    mtx_push();
    F_51D88(o, v);
    if (g->w0 & 0x2000000)
        g->x = -a;
    else
        g->x = a;
    g->y = b;
    g->z = c;
    mtx_pop();
    mtx_pop();
}
