/* FUNC 0x41364 0xE0 */
typedef struct {
    char pad0[0x5E];
    short s5E;                     /* 0x5E */
    char pad60[0x1BA - 0x60];
    unsigned char b1BA;            /* 0x1BA */
    char pad1BB[0x19F2 - 0x1BB];
    short s19F2;                   /* 0x19F2 */
    char pad19F4[0x1A56 - 0x19F4];
    short s1A56;                   /* 0x1A56 */
    short s1A58;                   /* 0x1A58 */
    char pad1A5A[0x1A5C - 0x1A5A];
    short s1A5C;                   /* 0x1A5C */
    char pad1A5E[0x2338 - 0x1A5E];
    int w2338;                     /* 0x2338 */
} Player;

typedef struct {
    char pad0[4];
    short s4;                      /* 0x4 */
    short s6;                      /* 0x6 */
} Entry;

register Player *g asm("r14");

extern Entry *F_43CBC(unsigned char type);
extern int F_42E38(unsigned short x);

void F_41364(void)
{
    unsigned char t;
    short v, now, lim;
    Entry *e;

    t = g->b1BA;
    v = 0;
    switch (t) {
    case 0x1F:
        v = g->s19F2;
        break;
    case 6:
        now = g->s5E;
        lim = g->s1A56;
        if (now >= lim) {
            v = g->s1A5C;
            lim = g->s1A58;
            g->s1A5C = 0;
            g->s1A56 = 0;
            g->s1A58 = 0;
            if (now > lim)
                v = 0;
        }
        break;
    default:
        e = F_43CBC(t);
        if (e) {
            now = g->s5E;
            lim = e->s4;
            if (now >= lim) {
                v = e->s6;
                if (t != 2)
                    g->w2338 = 0;
            }
        } else
            g->b1BA = 0;
        break;
    }
    if (v)
        F_42E38(v);
}
