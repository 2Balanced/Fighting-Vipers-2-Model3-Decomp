/* FUNC 0x480C4 0x54 */
/* RODATA 0xA1768 */
typedef struct {
    int id;
    float v;            /* 0x4 */
    int pad;
} Ent;

typedef struct {
    char pad0[0xDBC];
    Ent *ent;           /* 0xDBC */
    char pad1[0xE30 - 0xDC0];
    float hi;           /* 0xE30 */
    float lo;           /* 0xE34 */
} Obj;

void F_480C4(Obj *o)
{
    Ent *e = o->ent;
    float hi = -1000.0f, lo = 1000.0f;
    int i;

    for (i = 0; i < 28; i++, e++) {
        if (e->v > hi)
            hi = e->v;
        if (e->v < lo)
            lo = e->v;
    }
    o->lo = lo;
    o->hi = hi;
}
