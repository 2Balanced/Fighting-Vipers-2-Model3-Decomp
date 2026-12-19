/* FUNC 0x406E8 0x78C */
typedef struct {
    char pad0[0xC2];
    unsigned short hC2;            /* 0xC2 */
} Chara;

typedef union {
    int w;
    unsigned short h[2];
    unsigned char b[4];
} Cmd;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    short sC;                      /* 0xC */
    char padE[0x48 - 0xE];
    Cmd u48, u4C, u50;             /* 0x48 */
    int w54;                       /* 0x54 */
    char pad58[0x5C - 0x58];
    unsigned short h5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0x8C - 0x70];
    Chara *p8C;                    /* 0x8C */
    char pad90[0xB4 - 0x90];
    unsigned short hB4;            /* 0xB4 */
    char padB6[0x19C - 0xB6];
    unsigned short h19C;           /* 0x19C */
    short s19E;                    /* 0x19E */
    char pad1A0[0x1B0 - 0x1A0];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0x19E8 - 0x1B4];
    int w19E8;                     /* 0x19E8 */
    char pad19EC[0x1A00 - 0x19EC];
    int w1A00;                     /* 0x1A00 */
    char pad1A04[0x1A2C - 0x1A04];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1A3E - 0x1A2E];
    short s1A3E;                   /* 0x1A3E */
    char pad1A40[0x1A6C - 0x1A40];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[0x1A7E - 0x1A6E];
    unsigned char b1A7E;           /* 0x1A7E */
} Player;

typedef struct {
    unsigned char b0, b1;
    unsigned short h2, h4;
} Rec;

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int D_580E28;
extern int F_42E38(unsigned short);
extern Rec *F_411CC(unsigned short, unsigned char);
extern void F_43BD8(int, int), F_40E74(Rec *);

void F_406E8(void)
{
    Player *p = g, *q = g2;
    unsigned char a, b;

    if (g->u50.b[0] == 0xC)
        return;
    if (g2->u50.b[0] == 0xC)
        return;
    a = g->u48.b[0];
    b = g2->u48.b[0];
    if (g->u4C.b[0] == 0x29 || g2->u4C.b[0] == 0x29) {
        unsigned char c = g->u48.b[3], d = g2->u48.b[3];

        if (c != 0 && (a == 0 || a == 0x2B)) {
            switch (b) {
            case 0xC:
            case 0x1E:
            case 0x29:
            case 0x2D:
                break;
            default:
                g->w0 &= ~0x8000000;
                g2->w0 &= ~0x8000000;
                g->w6C &= 0x5FFFFFFF;
                g2->w6C &= 0x5FFFFFFF;
                if (g2->u48.w == 0)
                    g2->u48.w = 0x1000000;
                return;
            }
        }
        if (d != 0 && (b == 0 || b == 0x2B)) {
            switch (a) {
            case 0xC:
            case 0x1E:
            case 0x29:
            case 0x2D:
                break;
            default:
                g->w0 &= ~0x8000000;
                g2->w0 &= ~0x8000000;
                g->w6C &= 0x5FFFFFFF;
                g2->w6C &= 0x5FFFFFFF;
                if (g->u48.w == 0)
                    g->u48.w = 0x1000000;
                return;
            }
        }
        if ((g->u4C.b[0] == 0x29 || g->u4C.b[0] == 0x2A) && !(g2->u4C.b[0] == 0x29 || g2->u4C.b[0] == 0x2A)) {
            g->u4C.w = 0;
            g->w0 &= ~0x8000000;
            g->w6C &= 0x5FFFFFFF;
        }
        if ((g2->u4C.b[0] == 0x29 || g2->u4C.b[0] == 0x2A) && !(g->u4C.b[0] == 0x29 || g->u4C.b[0] == 0x2A)) {
            g2->u4C.w = 0;
            g2->w0 &= ~0x8000000;
            g2->w6C &= 0x5FFFFFFF;
        }
    }
    if (a == 0x2D || b == 0x2D) {
        if (a != 0x2D) {
            g = q;
            g2 = p;
        }
        g->w0 |= 0x8000000;
        g2->u48.b[0] = 0x2E;
        g2->b1A7E = g->b1A7E;
        return;
    }
    if (a == 0x1A || b == 0x1A) {
        unsigned char c, d;

        if (a != 0x1A) {
            g = q;
            g2 = p;
        }
        c = g2->u48.b[0];
        d = g2->u4C.b[0];
        if (c == 0x16 || c == 0x14 || d == 0x16 || d == 0x14) {
            g2->u48.w = 0x1000000;
            g2->w6C &= 0x7FFFFFFF;
            return;
        }
        g = p;
        g2 = q;
    }
    if (a == 0x16 || b == 0x16) {
        int w, t, u, v;
        short n;

        if (a != 0x16) {
            g = q;
            g2 = p;
        }
        w = g->w0;
        t = g->w6C;
        u = g2->w0;
        w = (w & ~0x2000000) | (u & 0x2000000);
        w = (w & ~0x200000) | (u & 0x200000);
        v = g2->w6C;
        g->w0 = w;
        t = (t & ~0x400) | (v & 0x400);
        g->w6C = t;
        F_42E38(g->u48.h[1]);
        g->h19C = g2->h5C;
        n = g2->s1A2C - g->s1A3E;
        g->s19E = n;
        n--;
        if (n > g2->s5E) {
            g2->u48.w = g->w19E8 + 0xD000000;
            return;
        }
        g2->w54 = g->w19E8 + 0xD000000;
        g = p;
        g2 = q;
    }
    if (a == 0x17 || b == 0x17) {
        Chara *c;
        Rec *r;

        if (a != 0x17) {
            g = q;
            g2 = p;
        }
        c = g->p8C;
        if (g2->w1A00 & 0x8000000)
            g->sC = -g->hB4;
        else
            g->sC = g->hB4;
        g2->sC = g2->hB4;
        g->s1A6C = 0;
        g2->s1A6C = 0;
        g->w6C &= ~0x2000000;
        g2->w6C &= ~0x2000000;
        if (g2->w1A00 & 0x40000000) {
            r = F_411CC(g->u48.h[1] & 0x1FFF, 5);
            if (r == 0)
                return;
            if (g2->w1A00 & 0x10000000) {
                g->u48.b[0] = 0x29;
                g2->u48.w = r->h4 + 0x2A000000;
            } else {
                g->u48.b[0] = 0xC;
                g2->u48.w = r->h4 + 0xD000000;
            }
            F_40E74(r);
            return;
        } else {
            r = F_411CC(c->hC2, 5);
            if (r == 0)
                return;
            g->u48.w = c->hC2 + 0x29000000;
            g2->u48.w = r->h4 + 0x2A000000;
        }
        F_40E74(r);
        return;
    }
    if (a == 0x26 || b == 0x26) {
        Rec *r;

        if (a == 0x26 && b == 0x26) {
            if (D_580E28 & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x26) {
            g = q;
            g2 = p;
        }
        if (g2->w6C & 0x8000000) {
            g->u48.w = 0;
            return;
        }
        r = F_411CC(g->u48.h[1], 5);
        if (r == 0)
            return;
        g2->u48.b[0] = 0x27;
        g2->u48.b[1] = g->u48.b[1];
        g2->u48.h[1] = r->h4;
        F_40E74(r);
        return;
    }
    if (a == 0x22 || b == 0x22) {
        Rec *r;

        if (a == 0x22 && b == 0x22) {
            if (D_580E28 & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x22) {
            g = q;
            g2 = p;
        }
        r = F_411CC(g->u48.h[1], 5);
        if (r == 0)
            return;
        g2->u48.b[0] = 0x25;
        g2->u48.b[1] = g->u48.b[1];
        g2->u48.h[1] = r->h4 + 0x4000;
        g2->f1B0 = g->f1B0;
        if (!(g2->w6C & 0x80000)) {
            Player *t = g;

            g = g2;
            g2 = t;
            F_43BD8(g->w0, g->w6C);
            g2 = g;
            g = t;
            g2->w6C |= 0x80000;
        }
        F_40E74(r);
        return;
    }
    if (a == 0x29 || b == 0x29) {
        Rec *r;

        if (a == 0x29 && b == 0x29) {
            if (D_580E28 & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x29) {
            g = q;
            g2 = p;
        }
        r = F_411CC(g->u48.h[1], 5);
        if (r == 0)
            return;
        g2->u48.b[0] = 0x2A;
        g2->u48.b[1] = g->u48.b[1];
        g2->u48.h[1] = r->h4;
        F_40E74(r);
        return;
    }
    if (a == 0x1E || b == 0x1E) {
        Rec *r;

        if (a == 0x1E && b == 0x1E) {
            if (D_580E28 & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0x1E) {
            g = q;
            g2 = p;
        }
        if (g2->w6C & 0x8000000) {
            g->u48.w = 0;
            return;
        }
        if (g2->w0 & 0x4000000) {
            g->u48.w = 0x1000000;
            g->w6C &= 0x7FFFFFFF;
            return;
        }
        r = F_411CC(g->u48.h[1], 5);
        if (r == 0)
            return;
        g2->u48.b[0] = 0xD;
        g2->u48.b[1] = g->u48.b[1];
        g2->u48.h[1] = r->h4;
        F_40E74(r);
        return;
    }
    if (a == 0xC || b == 0xC) {
        Rec *r;

        if (a == 0xC && b == 0xC) {
            if (D_580E28 & 1) {
                g = q;
                g2 = p;
            }
        } else if (b == 0xC) {
            g = q;
            g2 = p;
        }
        if (g2->w6C & 0x8000000) {
            g->u48.w = 0;
            return;
        }
        r = F_411CC(g->u48.h[1], 5);
        if (r == 0)
            return;
        g2->u48.b[0] = 0xD;
        g2->u48.b[1] = g->u48.b[1];
        g2->u48.h[1] = r->h4;
        F_40E74(r);
    }
}
