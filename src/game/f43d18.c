/* FUNC 0x43D18 0x16C */
/* RODATA 0xA1580 */
typedef struct {
    char pad0[0x58];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[4];
    int w74;                       /* 0x74 */
    char pad78[0x1AA - 0x78];
    short s1AA;                    /* 0x1AA */
    char pad1AC[0x1A2C - 0x1AC];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1B08 - 0x1A2E];
    short s1B08;                   /* 0x1B08 */
    short s1B0A;                   /* 0x1B0A */
    char pad1B0C[0x1B14 - 0x1B0C];
    short s1B14;                   /* 0x1B14 */
} G;

typedef struct {
    short s0;
    short s2;                      /* 0x2 */
} Ent;

register G *g asm("r14");
register G *g2 asm("r15");

extern int *D_B4368[];
extern unsigned short attack_hit_table_lookup(int);
extern Ent *F_411CC(unsigned short, unsigned char);
extern int F_42E38(unsigned short);

int F_43D18(void)
{
    unsigned short id;
    short m, n;
    G *t;
    Ent *e;

    if ((g->w6C & 0x40000) && g->s1B14 == g->s1AA) {
        m = g->s1A2C;
        m--;
        if (m <= 0)
            m = 1;
        n = g->s5E;
        do {
            if (n > m)
                n = m;
            g->s5E = n;
            g->f58 = n;
            return 1;
        } while (0);
    }
    if (g->w74 >= 0) {
        t = g;
        g = g2;
        g2 = t;
        id = attack_hit_table_lookup(0);
        g2 = g;
        g = t;
        if (id != 0 && (*D_B4368[id - 1] & 0x40000)) {
            e = F_411CC(id, 2);
            if (e != 0) {
                short k = g2->s1B0A - g2->s1B08;
                short l = e->s2 - 1;

                if (l >= k) {
                    F_42E38(id);
                    return 1;
                }
            }
        }
    }
    return 0;
}
