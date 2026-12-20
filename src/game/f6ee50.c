/* FUNC 0x6EE50 0x27C */
/* RODATA 0xB3E18 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    char pad0[0x268];
    int time;                      /* 0x268 */
    char pad26C[0x274 - 0x26C];
    int games;                     /* 0x274 */
    char pad278[0x440 - 0x278];
    int clear[16][2];              /* 0x440 */
    int count[16][2];              /* 0x4C0 */
} Book;

typedef struct {
    unsigned short days, h, m, s;  /* 0x0 */
} Time;

extern const Line D_B3690[];
extern Book D_11F024;
extern Time D_580B7C;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);
extern void F_6F83C(unsigned int t);

void F_6EE50(void)
{
    char buf[0x100];
    unsigned char i;
    int n;
    Book *b = &D_11F024;

    for (i = 0; i < 16; i++) {
        int row = i * 2;

        n = *b->clear[i] + b->clear[i][1];
        F_3DD5C(buf, "%6d  %6d               %6d  %6d", b->count[i][0], b->clear[i][0],
                b->count[i][1], b->clear[i][1]);
        draw_text(buf, D_30EDCC, D_B3690[6].x + 0xB, D_B3690[row + 6].y, 0, 0);
    }
    for (i = 0; i < 0x26; i++)
        draw_text(D_B3690[i].s, D_30EDCC, D_B3690[i].x, D_B3690[i].y, 0, 0);
    F_3DD5C(buf, "%6d", D_11F024.games);
    draw_text(buf, D_30EDCC, D_B3690[0].x + 0x12, D_B3690[0].y, 0, 0);
    F_3DD5C(buf, "%6d", n);
    draw_text(buf, D_30EDCC, D_B3690[1].x + 0x12, D_B3690[1].y, 0, 0);
    F_6F83C(D_11F024.time);
    F_3DD5C(buf, "%4dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
    draw_text(buf, D_30EDCC, D_B3690[2].x + 0x14, D_B3690[2].y, 0, 0);
    F_6F83C(D_11F024.time / D_11F024.games);
    F_3DD5C(buf, "%4dD %2dH %2dM %2dS", D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
    draw_text(buf, D_30EDCC, D_B3690[3].x + 0x14, D_B3690[3].y, 0, 0);
}
