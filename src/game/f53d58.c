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

extern void F_1FC0(void);
extern void F_51D88(Obj *, float);
extern void F_201C(void);

void F_53D58(Obj *o, int mode, float v)
{
    register float a asm("61"), b asm("62"), c asm("63");

    F_1FC0();
    F_51D88(o, v);
    o = o->next;
    F_1FC0();
    F_51D88(o, v);
    if (g->w0 & 0x2000000)
        g->x = -a;
    else
        g->x = a;
    g->y = b;
    g->z = c;
    F_201C();
    F_201C();
}
