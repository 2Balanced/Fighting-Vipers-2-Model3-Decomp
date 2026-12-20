/* FUNC 0x3A4DC 0x3FC */
/* RODATA 0xA1130 */
/* DATA 0x27431C */
typedef struct {
    char *name;                    /* 0x0 */
    char pad4[4];
    void *p8;                      /* 0x8 */
    char *pC;                      /* 0xC */
    char pad10[0x1C - 0x10];
    unsigned char b1C, b1D;        /* 0x1C */
    unsigned char type, b1F;       /* 0x1E */
} Item;                            /* 0x20 */

extern int F_3DD5C(char *, const char *, ...);
extern int F_3DD2C(const char *);
extern void str_ncopy(char *, char *, int);
extern int F_3A94C(char *, int *, unsigned int), F_3A904(char *, int *, unsigned int, unsigned int);
extern float F_3A9DC(char *, int *, unsigned int);


/* How each type of value is printed. */
char *D_27431C[] = {
    "%13.4f", "%13.8f", "%8d", "%8d", "%8x", "%08x", "%8X", "%08X", "", "", "", "", "",
};

char *D_274350[] = {"OFF", "ON "};

void F_3A4DC(Item *it, int no, char *p, int w, int q, int len)
{
    char buf[0x50];
    char *d, *s, *fmt, *t;
    char **names;
    int n;

    d = p + len + 3;
    str_ncopy(p + 2, it->name, len);
    fmt = D_27431C[it->type];
    switch (it->type) {
    case 0:
    case 1:
        F_3DD5C(buf, fmt, F_3A9DC(it->pC, (int *)q, it->b1C));
        str_ncopy(d - 5, buf, F_3DD2C(buf));
        break;
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
        F_3DD5C(buf, fmt, F_3A94C(it->pC, (int *)q, it->b1C));
        str_ncopy(d, buf, F_3DD2C(buf));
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
        str_ncopy(d, s, n);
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
        str_ncopy(d, s, n);
        break;
    case 14:
        str_ncopy(d, D_274350[F_3A904(it->pC, (int *)q, it->b1C, it->b1D)], 3);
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
            str_ncopy(d, names[n], 0x40 - len);
            break;
        case 9:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = it->p8;
            t = names[n];
            n = F_3DD2C(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            str_ncopy(d, t, n);
            break;
        case 2:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = *(char ***)it->p8;
            str_ncopy(d, names[n], 0x40 - len);
            break;
        case 10:
            n = F_3A94C(it->pC, (int *)q, it->b1C);
            names = *(char ***)it->p8;
            t = names[n];
            n = F_3DD2C(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            str_ncopy(d, t, n);
            break;
        }
        break;
    case 16:
        break;
    }
}
