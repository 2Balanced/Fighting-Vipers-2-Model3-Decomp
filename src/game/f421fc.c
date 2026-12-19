/* FUNC 0x421FC 0x18 */
typedef struct {
    char pad[0x604A];
    unsigned short v;
} G;
register G *g asm("r14");

typedef struct {
    char pad[4];
    unsigned short v;
    char pad2[2];
} Rec;

void F_421FC(int a, int b, Rec **pp)
{
    Rec *r = *pp;

    g->v = r->v;
    *pp = r + 1;
}
