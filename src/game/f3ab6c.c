/* FUNC 0x3AB6C 0x15C */
typedef struct {
    char pad0[0x28];
    unsigned char x;               /* 0x28 */
    unsigned char y;               /* 0x29 */
    unsigned char w;               /* 0x2A */
    unsigned char h;               /* 0x2B */
} Win;

extern unsigned char D_30EDCC[];
extern void F_3AD94(unsigned char *, unsigned int, int, unsigned char *);
extern void draw_text(unsigned char *, unsigned char *, int, int, int, int);

void F_3AB6C(Win *p, int a, unsigned char *s)
{
    unsigned char buf[0x80];
    int x, y;

    F_3AD94(buf, p->w, 0, s);
    x = p->x;
    y = p->y;
    draw_text(buf, D_30EDCC, x, y, a, 0);
    F_3AD94(buf, p->w, 1, s);
    draw_text(buf, D_30EDCC, x, y + (p->h + 2), a, 0);
    buf[0] = s[1];
    buf[1] = 0;
    x = p->x;
    for (y = p->y + 1; y < p->y + p->h + 2; y++) {
        draw_text(buf, D_30EDCC, x, y, a, 0);
        draw_text(buf, D_30EDCC, x + p->w + 1, y, a, 0);
    }
}
