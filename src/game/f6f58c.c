/* FUNC 0x6F58C 0x2B0 */
/* RODATA 0xB3E70 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    unsigned char no;              /* 0x0 */
    char pad1[3];
    char *name;                    /* 0x4 */
} Chara;                           /* 0x8 */

typedef struct {
    char pad0[0x3C];
    unsigned char b3C, b3D;        /* 0x3C */
    char pad3E[0x2C0 - 0x3E];
    unsigned int w2C0[16];         /* 0x2C0 */
    unsigned int w300[16];         /* 0x300 */
} Book;

extern const Line D_B3CE8[];
extern Chara D_2927E4[];
extern Book D_11F024;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);

static inline void put(char *s, int x, int y, int n)
{
    draw_text(s, D_30EDCC, x, y + n, 0, 0);
}

void F_6F58C(void)
{
    char buf[0x100];
    unsigned char i;
    Chara *p;
    unsigned int total, total2, n, n2;
    float x, y, ft, ft2;

    total2 = 0;
    total = 0;
    for (i = 0; i < 2; i++)
        draw_text(D_B3CE8[i].s, D_30EDCC, D_B3CE8[i].x, D_B3CE8[i].y, 0, 0);
    for (p = D_2927E4, i = 0; i < 13; i++, p++) {
        total += D_11F024.w2C0[p->no];
        total2 += D_11F024.w300[p->no];
    }
    ft = total;
    ft2 = total2;
    for (p = D_2927E4, i = 0; i < 13; i++, p++) {
        n = D_11F024.w2C0[p->no];
        n2 = D_11F024.w300[p->no];
        if (total != 0)
            x = n * 100.0f / ft;
        else
            x = 0;
        if (total2 != 0)
            y = n2 * 100.0f / ft2;
        else
            y = 0;
        switch (p->no) {
        case 0xD:
            if (D_11F024.b3C != 0) {
                F_3DD5C(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
                put(buf, D_B3CE8[1].x, D_B3CE8[1].y, i * 2 + 2);
            }
            break;
        case 0xE:
            if (D_11F024.b3D != 0) {
                F_3DD5C(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
                put(buf, D_B3CE8[1].x, D_B3CE8[1].y, i * 2 + 2);
            }
            break;
        default:
            F_3DD5C(buf, "%s    %5d %6.2f%%  %5d %6.2f%%", p->name, n, x, n2, y);
            put(buf, D_B3CE8[1].x, D_B3CE8[1].y, i * 2 + 2);
            break;
        }
    }
}
