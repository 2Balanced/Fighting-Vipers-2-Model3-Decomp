/* FUNC 0x48FF4 0x5C */
typedef struct {
    int a;
    void (*fn)(void);
} Ent;

typedef struct {
    char pad[0x4C];
    union { unsigned char b; int w; } t;   /* 0x4C */
} G;

register G *g asm("r14");
extern Ent D_A17D0[];

void F_48FF4(void)
{
    Ent *e;

    if (g->t.b < 0x34) {
        if (g->t.w != 0) {
            e = &D_A17D0[g->t.b];
            if (e->fn != 0)
                e->fn();
        }
    }
}
