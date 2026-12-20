/* FUNC 0x6CCA4 0x2D0 */
/* RODATA 0xB2740 */
/* DATA 0x2924AC */
typedef struct {
    signed char x, y;              /* 0x0 */
    char pad2[2];
    char *s;                       /* 0x4 */
} Line;                            /* 0x8 */

typedef struct {
    char pad0[0x20];
    short s20, s22;                /* 0x20 */
    char pad24[0x2C - 0x24];
    unsigned char b2C, b2D, b2E, b2F, b30;  /* 0x2C */
    char pad31[0x34 - 0x31];
    unsigned char b34, b35, b36, b37, b38, b39, b3A;  /* 0x34 */
} Setup;

extern Setup D_120520;
extern unsigned char D_581465;
extern unsigned char D_30EDCC[];
extern void F_3B498(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);

char D_2924AC[4] = "\034";

/* The page GAME ASSIGNMENTS: place and text of its lines. */
const Line D_B2740[] = {
    {25, 3, {0}, "GAME ASSIGNMENTS"},
    {22, 8, {0}, "MATCH COUNT(1P)"},
    {22, 9, {0}, "MATCH COUNT(VS)"},
    {22, 11, {0}, "ROUND TIME(1P)"},
    {22, 12, {0}, "ROUND TIME(VS)"},
    {22, 14, {0}, "DIFFICULTY"},
    {22, 16, {0}, "ENERGY MAX(1P)"},
    {22, 17, {0}, "ENERGY MAX(VS)"},
    {22, 19, {0}, "ADVERTISE SOUND"},
    {22, 21, {0}, "SURVIVAL MODE"},
    {22, 23, {0}, "COUNTRY"},
    {22, 25, {0}, "VS FINISH"},
    {22, 27, {0}, "SUPER K.O."},
    {22, 29, {0}, "BIKE LOGO"},
    {22, 34, {0}, "INITIALIZE"},
    {22, 36, {0}, "EXIT"},
};

char *D_2924B0[] = {"OFF", "ON "};

/* The steps of the option DIFFICULTY. */
char *D_2924B8[] = {"VERY EASY", "EASY     ", "NORMAL   ", "HARD     ", "VERY HARD"};

/* The countries of the option COUNTRY. */
char *D_2924CC[] = {"JAPAN ", "U.S.A.", "EXPORT", "ASIA  "};

char *D_2924DC[] = {"JAPANESE", "AMERICAN"};

void F_6CCA4(void)
{
    char buf[0x100];
    unsigned char i;

    F_3B498();
    draw_text(D_2924AC, D_30EDCC, 0x14, D_B2740[D_581465 + 1].y, 0, 0);
    draw_text("SELECT WITH SERVICE BUTTON", D_30EDCC, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", D_30EDCC, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 16; i++) {
        draw_text(D_B2740[i].s, D_30EDCC, D_B2740[i].x, D_B2740[i].y, 0, 0);
        switch (i) {
        case 1:
            F_3DD5C(buf, "%d", D_120520.b2C);
            break;
        case 2:
            F_3DD5C(buf, "%d", D_120520.b2D);
            break;
        case 3:
            F_3DD5C(buf, "%d", D_120520.b35);
            break;
        case 4:
            F_3DD5C(buf, "%d", D_120520.b36);
            break;
        case 5:
            F_3DD5C(buf, "%s", D_2924B8[D_120520.b2E]);
            break;
        case 6:
            F_3DD5C(buf, "%d", D_120520.s20);
            break;
        case 7:
            F_3DD5C(buf, "%d", D_120520.s22);
            break;
        case 8:
            F_3DD5C(buf, "%s", D_2924B0[D_120520.b2F]);
            break;
        case 9:
            F_3DD5C(buf, "%s", D_2924B0[D_120520.b30]);
            break;
        case 10:
            F_3DD5C(buf, "%s", D_2924CC[D_120520.b37]);
            break;
        case 11:
            F_3DD5C(buf, "%s", D_2924B0[D_120520.b38]);
            break;
        case 12:
            if (D_120520.b2D > 2)
                F_3DD5C(buf, "%s", D_2924B0[D_120520.b34]);
            else
                F_3DD5C(buf, "-- ");
            break;
        case 13:
            if (D_120520.b37 == 0)
                F_3DD5C(buf, "%s", D_2924B0[D_120520.b3A]);
            else
                F_3DD5C(buf, "-- ");
            break;
        default:
            F_3DD5C(buf, "");
            break;
        }
        draw_text(buf, D_30EDCC, 0x28, D_B2740[i].y, 0, 0);
    }
}
