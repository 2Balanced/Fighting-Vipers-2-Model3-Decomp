/* FUNC 0x6F0CC 0x294 */
/* RODATA 0xB3E50 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    char *name;                    /* 0x0 */
    unsigned char no;              /* 0x4 */
} Entry;                           /* 0x8 */

typedef struct {
    char pad0[0x268];
    int time;                      /* 0x268 */
    char pad26C[0x274 - 0x26C];
    int games;                     /* 0x274 */
    char pad278[0x340 - 0x278];
    int wins[32];                  /* 0x340 */
    int used[32];                  /* 0x3C0 */
} Book;

typedef struct {
    unsigned short days, h, m, s;  /* 0x0 */
} Time;

extern const Line D_B39A8[];
extern const char D_B3E38[];       /* "%6d" */
extern const char D_B3E3C[];       /* "%4dD %2dH %2dM %2dS" */
extern Entry D_29284C[];
extern Book D_11F024;
extern Time D_580B7C;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);
extern void F_6F83C(unsigned int t);

void F_6F0CC(void)
{
    char buf[0x100];
    signed char i;
    int sum, y, row;
    Entry *e;

    for (i = 0; i <= 4; i++)
        draw_text(D_B39A8[i].s, D_30EDCC, D_B39A8[i].x, D_B39A8[i].y, 0, 0);
    F_3DD5C(buf, D_B3E38, D_11F024.games);
    draw_text(buf, D_30EDCC, D_B39A8[0].x + 0x12, D_B39A8[0].y, 0, 0);
    F_6F83C(D_11F024.time);
    F_3DD5C(buf, D_B3E3C, D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
    draw_text(buf, D_30EDCC, D_B39A8[2].x + 0x14, D_B39A8[2].y, 0, 0);
    F_6F83C(D_11F024.time / D_11F024.games);
    F_3DD5C(buf, D_B3E3C, D_580B7C.days, D_580B7C.h, D_580B7C.m, D_580B7C.s);
    draw_text(buf, D_30EDCC, D_B39A8[3].x + 0x14, D_B39A8[3].y, 0, 0);
    sum = 0;
    for (i = 0, e = D_29284C; i <= 0xC; i++, e++) {
        sum += D_11F024.used[e->no];
        F_3DD5C(buf, " %s  %6d    %6d", e->name, D_11F024.wins[e->no], D_11F024.used[e->no]);
        y = D_B39A8[4].y;
        row = i + 2;
        draw_text(buf, D_30EDCC, D_B39A8[4].x, y + row, 0, 0);
    }
    F_3DD5C(buf, D_B3E38, sum);
    draw_text(buf, D_30EDCC, D_B39A8[1].x + 0x12, D_B39A8[1].y, 0, 0);
}
