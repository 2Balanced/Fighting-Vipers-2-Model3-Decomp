/* FUNC 0x70360 0xB48 */
/* RODATA 0xB3F80 */
/* DATA 0x2928B8 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    unsigned char no;              /* 0x0 */
    char pad1[3];
    char *name;                    /* 0x4 */
} Chara;                           /* 0x8 */

typedef struct {
    int w0, w4, w8, wC;            /* 0x0 */
    int w10;                       /* 0x10 */
    unsigned int a14[16];          /* 0x14 */
    unsigned int a54[16];          /* 0x54 */
    unsigned int a94[16];          /* 0x94 */
} Stat;                            /* 0xD4 */

typedef struct {
    char pad0[0x3C];
    unsigned char b3C, b3D;        /* 0x3C */
} Book;

static const Line vsTotal[2] = {
    { 0x1A, 3, "VS DIAGRAM" },
    { 2, 8, "CHARACTER  FIGHT   WIN  LOSE  DRAW    KO SKO_1 SKO_2 JUDGE" },
};
static const Line vsOne[2] = {
    { 0x12, 3, "VS DIAGRAM" },
    { 2, 8, "CHARACTER  FIGHT   WIN  LOSE  DRAW  RATIO" },
};
extern Chara D_2927E4[];
extern Stat D_11F7E0[];
extern Book D_11F024;
extern unsigned char D_30EDCC[];
extern int D_580EB4;
extern signed char D_580D84, D_580D85, D_581588, D_581688;
extern unsigned char D_58FD9B;
extern int D_58FD54, D_2750B8;
extern void F_3B498(void);
void F_70924(Chara *);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);

char D_2928B8[4] = "\034";

static inline void put(char *s, int x, int y, int n)
{
    draw_text(s, D_30EDCC, x, y + n, 0, 0);
}

void F_70360(void)
{
    char buf[0x100];
    signed char i, j;
    unsigned char no, y;
    int tn, ta, tb, t10, t0, t4, t8, tc;
    int n, a, b, w10, w0, w4, w8, wc;

    D_580D85 = D_581588;
    D_580D84 = D_581688;
    if (D_580D85 != 0) {
        F_3B498();
        F_70924(&D_2927E4[D_580D85 - 1]);
    } else {
        F_3B498();
        draw_text("SELECT WITH SERVICE BUTTON", D_30EDCC, 0x12, 0x2D, 0, 0);
        draw_text("AND PRESS TEST BUTTON", D_30EDCC, 0x14, 0x2E, 0, 0);
        for (i = 0; i < 2; i++)
            draw_text(vsTotal[i].s, D_30EDCC, vsTotal[i].x, vsTotal[i].y, 0, 0);
        tn = ta = tb = t10 = t0 = t4 = t8 = tc = 0;
        for (i = 0; i < 13; i++) {
            no = D_2927E4[i].no;
            n = a = b = 0;
            for (j = 0; j < 13; j++) {
                n += D_11F7E0[no].a14[D_2927E4[j].no];
                a += D_11F7E0[no].a54[D_2927E4[j].no];
                b += D_11F7E0[no].a94[D_2927E4[j].no];
            }
            w10 = D_11F7E0[no].w10;
            w0 = D_11F7E0[no].w0;
            w4 = D_11F7E0[no].w4;
            w8 = D_11F7E0[no].w8;
            wc = D_11F7E0[no].wC;
            tn += n;
            ta += a;
            tb += b;
            t10 += w10;
            t0 += w0;
            t4 += w4;
            t8 += w8;
            tc += wc;
            switch (no) {
            case 0xD:
                if (D_11F024.b3C != 0)
                    F_3DD5C(buf, "%s  %5d %5d %5d %5d %5d %5d %5d %5d", D_2927E4[i].name, n, a, b, w10, w0, w4, w8, wc);
                else
                    F_3DD5C(buf, "");
                break;
            case 0xE:
                if (D_11F024.b3D != 0)
                    F_3DD5C(buf, "%s  %5d %5d %5d %5d %5d %5d %5d %5d", D_2927E4[i].name, n, a, b, w10, w0, w4, w8, wc);
                else
                    F_3DD5C(buf, "");
                break;
            default:
                F_3DD5C(buf, "%s  %5d %5d %5d %5d %5d %5d %5d %5d", D_2927E4[i].name, n, a, b, w10, w0, w4, w8, wc);
                break;
            }
            put(buf, vsTotal[1].x + 2, vsTotal[1].y, i * 2 + 3);
        }
        F_3DD5C(buf, "TOTAL    %5d %5d %5d %5d %5d %5d %5d %5d", tn, ta, tb, t10, t0, t4, t8, tc);
        put(buf, vsTotal[1].x + 2, vsTotal[1].y, 0x1E);
        put("EXIT", vsTotal[1].x + 2, vsTotal[1].y, 0x20);
        if (D_580EB4 & 0x40525208) {
            D_580D84++;
            if ((D_2927E4[D_580D84].no == 0xD) & (D_11F024.b3C == 0))
                D_580D84++;
            if ((D_2927E4[D_580D84].no == 0xE) & (D_11F024.b3D == 0))
                D_580D84++;
            if (D_580D84 > 0xD)
                D_580D84 = 0;
        } else if (D_580EB4 & 0xA4A400) {
            D_580D84--;
            if ((D_2927E4[D_580D84].no == 0xE) & (D_11F024.b3D == 0))
                D_580D84--;
            if ((D_2927E4[D_580D84].no == 0xD) & (D_11F024.b3C == 0))
                D_580D84--;
            if (D_580D84 < 0)
                D_580D84 = 0xD;
        } else if (D_580EB4 & 0x80010104) {
            D_580D85 = D_580D84 + 1;
            if (D_580D84 == 0xD) {
                D_580D85 = 0;
                D_58FD9B = 0;
            }
        }
        if (D_580D84 == 0xD)
            y = vsTotal[1].y + 0x20;
        else
            y = vsTotal[1].y + (D_580D84 * 2 + 3);
        draw_text(D_2928B8, D_30EDCC, vsTotal[1].x, y, 0, 0);
    }
    D_581588 = D_580D85;
    D_581688 = D_580D84;
}

void F_70924(Chara *c)
{
    char buf[0x100];
    signed char i;
    Chara *p;
    unsigned int tn, tw, tl, tr, n, a, b, d;
    float x;

    draw_text("SELECT WITH SERVICE BUTTON", D_30EDCC, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", D_30EDCC, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 2; i++)
        draw_text(vsOne[i].s, D_30EDCC, vsOne[i].x, vsOne[i].y, 0, 0);
    draw_text(c->name, D_30EDCC, vsOne[0].x + 0xB, vsOne[0].y, 0, 0);
    tn = tw = tl = tr = 0;
    for (i = 0, p = D_2927E4; i < 13; i++, p++) {
        n = D_11F7E0[c->no].a14[p->no];
        a = D_11F7E0[c->no].a54[p->no];
        b = D_11F7E0[c->no].a94[p->no];
        d = n - a - b;
        tn += n;
        tw += a;
        tl += b;
        tr += d;
        if (n != 0)
            x = (float)a * 100.0 / (float)n;
        else
            x = 0;
        switch (p->no) {
        case 0xD:
            if (D_11F024.b3C != 0) {
                F_3DD5C(buf, "%s  %5d %5d %5d %5d   %6.2f%%", p->name, n, a, b, d, x);
                put(buf, vsOne[1].x + 2, vsOne[1].y, i * 2 + 3);
            }
            break;
        case 0xE:
            if (D_11F024.b3D != 0) {
                F_3DD5C(buf, "%s  %5d %5d %5d %5d   %6.2f%%", p->name, n, a, b, d, x);
                put(buf, vsOne[1].x + 2, vsOne[1].y, i * 2 + 3);
            }
            break;
        default:
            F_3DD5C(buf, "%s  %5d %5d %5d %5d   %6.2f%%", p->name, n, a, b, d, x);
            put(buf, vsOne[1].x + 2, vsOne[1].y, i * 2 + 3);
            break;
        }
    }
    if (tn != 0)
        x = (float)tw * 100.0 / (float)tn;
    else
        x = 0;
    F_3DD5C(buf, "TOTAL    %5d %5d %5d %5d   %6.2f%%", tn, tw, tl, tr, x);
    draw_text(buf, D_30EDCC, vsOne[1].x + 2, vsOne[1].y + 0x1E, 0, 0);
    if (D_580EB4 & 0x40525208) {
        D_580D85++;
        if ((D_2927E4[D_580D85 - 1].no == 0xD) & (D_11F024.b3C == 0))
            D_580D85++;
        if ((D_2927E4[D_580D85 - 1].no == 0xE) & (D_11F024.b3D == 0))
            D_580D85++;
        if (D_580D85 > 0xD)
            D_580D85 = 1;
    } else if (D_580EB4 & 0xA4A400) {
        D_580D85--;
        if (D_580D85 <= 0)
            D_580D85 = 0xD;
        if ((D_2927E4[D_580D85 - 1].no == 0xE) & (D_11F024.b3D == 0))
            D_580D85--;
        if ((D_2927E4[D_580D85 - 1].no == 0xD) & (D_11F024.b3C == 0))
            D_580D85--;
    } else if (D_580EB4 & 0x80010104) {
        D_580D84 = D_580D85 - 1;
        D_580D85 = 0;
    }
}

void F_70E84(void)
{
    D_58FD54 = 0x40;
    if (D_2750B8 == 0)
        D_58FD54 = 0;
}
