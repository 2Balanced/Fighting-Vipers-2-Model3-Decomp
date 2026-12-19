/* FUNC 0x48604 0x58 */
typedef struct { void (*fn)(void); int arg; } Ent;
typedef struct {
    char pad[0x48];
    union { unsigned char b; int w; } t;   /* 0x48 */
} G;
register G *g asm("r14");
extern Ent D_A17D0[];

void F_48604(void)
{
    if (g->t.b < 0x34) {
        if (g->t.w != 0)
            D_A17D0[g->t.b].fn();
        g->t.w = 0;
    }
}
