/* FUNC 0x6B988 0x68 */
typedef struct {
    char pad[0x74];
    short angle;            /* 0x74 */
} Sub;

typedef struct {
    char pad[0x28];
    float x;                /* 0x28 */
    float z;                /* 0x2C */
} Pt;

typedef struct {
    char pad0[0x5E44];
    Sub sub;                /* 0x5E44 */
    char pad1[0x5FAC - 0x5EBA];
    int flags;              /* 0x5FAC */
    char pad2[0x6668 - 0x5FB0];
    Pt a;                   /* 0x6668 */
    char pad3[0x6758 - 0x6698];
    Pt b;                   /* 0x6758 */
} G;

register G *g asm("r14");

extern int atan2_angle(float, float);    /* asm; an angle from two coordinates */

/* With flag 0x20 set, points sub's angle away from b as seen from a (the angle
   of a - b turned half way round). The first test, r14 != -0x5E45, is the
   sub pointer compared with -1. */
void F_6B988(void)
{
    Pt *a = &g->a;
    Pt *b = &g->b;
    Sub *s = &g->sub;

    if (s != (Sub *)-1 && (g->flags & 0x20))
        s->angle = 0x8000 - atan2_angle(a->x - b->x, a->z - b->z);
}
