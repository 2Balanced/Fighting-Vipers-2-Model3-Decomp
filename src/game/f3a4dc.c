/* FUNC 0x3A4DC 0x3FC */
typedef struct {
    char *name;                    /* 0x0 */
    char pad4[4];
    void *p8;                      /* 0x8 */
    char *pC;                      /* 0xC */
    char pad10[0x1C - 0x10];
    unsigned char b1C, b1D;        /* 0x1C */
    unsigned char type, b1F;       /* 0x1E */
} Item;                            /* 0x20 */

extern char *D_27431C[], *D_274350[];
extern int F_3DD5C(char *, const char *, ...);
extern int F_3DD2C(const char *);
extern void F_1E50(char *, char *, int);
extern int F_3A94C(char *, int *, unsigned int), F_3A904(char *, int *, unsigned int, unsigned int);
extern float F_3A9DC(char *, int *, unsigned int);

void F_3A4DC(Item *it, int no, char *p, int w, int q, int len)
{
    char buf[0x50];
    char *d, *s, *fmt, *t;
    char **names;
    int n;

    d = p + len + 3;
    F_1E50(p + 2, it->name, len);
    fmt = D_27431C[it->type];
    switch (it->type) {
    case 0:
    case 1:
        F_3DD5C(buf, fmt, F_3A9DC(it->pC, (int *)q, it->b1C));
        F_1E50(d - 5, buf, F_3DD2C(buf));
        break;
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
        F_3DD5C(buf, fmt, F_3A94C(it->pC, (int *)q, it->b1C));
        F_1E50(d, buf, F_3DD2C(buf));
        break;
    case 8:
    case 9:
    case 10:
        if (it->b1C <= 0xF)
            s = it->pC;
        else if (it->b1C <= 0x1F)
            s = it->pC + q;
        else
            s = it->pC + *(int *)q;
        if (it->type == 8) {
            n = 0x40 - len;
        } else if (it->type == 10) {
            n = 0x40 - len;
            d = p + 2;
        } else {
            n = F_3DD2C(s);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
        }
        F_1E50(d, s, n);
        break;
    case 11:
    case 12:
    case 13:
        if (it->b1C <= 0xF)
            s = *(char **)it->pC;
        else if (it->b1C <= 0x1F)
            s = *(char **)(it->pC + q);
        else
            s = *(char **)(it->pC + *(int *)q);
        if (it->type == 11) {
            n = 0x40 - len;
        } else if (it->type == 13) {
            n = 0x40 - len;
            d = p + 2;
        } else {
            n = F_3DD2C(s);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
        }
        F_1E50(d, s, n);
        break;
    case 14:
        F_1E50(d, D_274350[F_3A904(it->pC, (int *)q, it->b1C, it->b1D)], 3);
        break;
    case 15:
        switch (it->b1F) {
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
        case 8:
            break;
        case 1:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = it->p8;
            F_1E50(d, names[n], 0x40 - len);
            break;
        case 9:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = it->p8;
            t = names[n];
            n = F_3DD2C(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            F_1E50(d, t, n);
            break;
        case 2:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = *(char ***)it->p8;
            F_1E50(d, names[n], 0x40 - len);
            break;
        case 10:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = *(char ***)it->p8;
            t = names[n];
            n = F_3DD2C(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            F_1E50(d, t, n);
            break;
        }
        break;
    case 16:
        break;
    }
}
