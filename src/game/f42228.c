/* FUNC 0x42228 0x34 */
typedef struct {
    char pad0[0x5E3C];
    int f5e3c;              /* 0x5E3C */
    short f5e40;            /* 0x5E40 */
} Globals;

register Globals *g asm("r14");

typedef struct {
    char pad0[3];
    unsigned char hi;       /* 0x03 */
    unsigned short lo;      /* 0x04 */
    unsigned char tag;      /* 0x06 */
    char pad1;
} Rec;

void F_42228(void *a, void *b, Rec **c)
{
    Rec *p = *c;

    g->f5e3c |= p->lo + ((int)p->hi << 16);
    g->f5e40 = p->tag;
    *c = p + 1;
}
