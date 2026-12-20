/* FUNC 0x6FAEC 0x1A8 */
/* RODATA 0xB3F2C */
typedef struct {
    signed char x, y;
    char pad[2];
    char *s;
} Msg;

typedef struct {
    char pad0[0x37];
    unsigned char region;          /* 0x37 */
} Config;

extern char D_B3F74[];
extern Config D_120520;
extern unsigned char D_30EDCC[];
extern char D_2928B4[];
extern unsigned char D_580B84, D_58FD9B;
extern signed char D_580B85;
extern int D_580EB4;
extern void F_3B498(void), init_bookkeep_assignment(void), save_bookkeep_assignment(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);

extern char D_B3F00[];
extern char D_B3EE0[];
extern char D_B3EC8[];

/* Place and text of the lines. The cursor stands at the second or the third. */
const Msg D_B3F2C[] = {
    {23, 3, {0}, "ALL INITIALIZE"},
    {25, 22, {0}, "YES(INITIAL)"},
    {25, 24, {0}, D_B3F00},
    {16, 45, {0}, D_B3EE0},
    {20, 46, {0}, D_B3EC8},
};

void F_6FAEC(void)
{
    unsigned char i;

    F_3B498();
    if (D_580B84 != 0) {
        draw_text(D_B3F74, D_30EDCC, 0x19, 0x16, 0, 0);
        if (D_580B84 == 1)
            D_58FD9B = 0;
        D_580B84--;
        return;
    }
    for (i = 0; i < 5; i++)
        draw_text(D_B3F2C[i].s, D_30EDCC, D_B3F2C[i].x, D_B3F2C[i].y, 0, 0);
    if (D_580EB4 & 0x40F6F608)
        D_580B85 ^= 1;
    draw_text(D_2928B4, D_30EDCC, 0x14, D_B3F2C[D_580B85 + 1].y, 0, 0);
    if (D_580EB4 & 0x80010104) {
        if (D_580B85 != 0)
            D_58FD9B = 0;
        else {
            unsigned char r = D_120520.region;

            init_bookkeep_assignment();
            D_580B84 = 0x40;
            D_120520.region = r;
            save_bookkeep_assignment();
        }
    }
}
