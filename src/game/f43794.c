/* FUNC 0x43794 0x14 */
typedef struct {
    char pad[2];
    unsigned short w;
} Rec;

typedef struct {
    char pad[0x1A6C];
    short v;
} G;

register G *g asm("r14");

Rec *F_43794(Rec *r)
{
    g->v = -r->w;
    return r + 1;
}
