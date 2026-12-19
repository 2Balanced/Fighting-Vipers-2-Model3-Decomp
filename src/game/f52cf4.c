/* FUNC 0x52CF4 0x24 */
typedef struct {
    char pad0[0x480];
    int  f480;
    char pad1[0x2C];
    int  f4B0;
    char pad2[0x8C];
} Ent;

typedef struct {
    char pad[0x6338];
    Ent  ents[16];
} Globals;

typedef struct {
    char pad0[0x74];
    int *p74;
    char pad1[0xA0];
    int *p118;
} Obj;

register Globals *g asm("r14");

void F_52CF4(Obj *o, int n)
{
    o->p74 = &g->ents[n].f480;
    o->p118 = &g->ents[n].f4B0;
}
