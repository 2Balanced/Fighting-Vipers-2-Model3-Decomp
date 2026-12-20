/* FUNC 0x6F360 0x22C */
/* RODATA 0xB3E60 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    char pad0[0x27C];
    unsigned int total;            /* 0x27C */
    char pad280[0x5C0 - 0x280];
    unsigned int count[32];        /* 0x5C0 */
} Book;

typedef struct {
    unsigned short h, m, s;        /* 0x0 */
} Time;

extern const Line D_B3A00[];
extern const char D_B3E38[];       /* "%6d" */
extern Book D_11F024;
extern Time D_580B7C;
extern unsigned char D_30EDCC[];
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);
extern void F_6F8C0(unsigned int t);

void F_6F360(void)
{
    char buf[0x100];
    signed char i;
    unsigned int sum;

    for (i = 0; i <= 0x24; i++)
        draw_text(D_B3A00[i].s, D_30EDCC, D_B3A00[i].x, D_B3A00[i].y, 0, 0);
    sum = 0;
    F_6F8C0(D_11F024.total);
    F_3DD5C(buf, "%8d' %2d\" %2d", D_580B7C.h, D_580B7C.m, D_580B7C.s);
    draw_text(buf, D_30EDCC, D_B3A00[1].x + 0x14, D_B3A00[1].y, 0, 0);
    for (i = 0; i <= 0x1F; i++) {
        sum += D_11F024.count[i];
        F_3DD5C(buf, D_B3E38, D_11F024.count[i]);
        draw_text(buf, D_30EDCC, D_B3A00[i + 5].x + 0xB, D_B3A00[i + 5].y, 0, 0);
    }
    F_3DD5C(buf, D_B3E38, sum);
    draw_text(buf, D_30EDCC, D_B3A00[0].x + 0x16, D_B3A00[0].y, 0, 0);
    F_6F8C0(D_11F024.total / sum);
    F_3DD5C(buf, "%8d' %2d\" %2d", D_580B7C.h, D_580B7C.m, D_580B7C.s);
    draw_text(buf, D_30EDCC, D_B3A00[2].x + 0x14, D_B3A00[2].y, 0, 0);
}
