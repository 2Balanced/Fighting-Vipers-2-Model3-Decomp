/* FUNC 0x6E0E8 0x604 */
/* RODATA 0xB2D94 */
/* DATA 0x292504 */
typedef struct {
    signed char x, y;              /* 0x0 */
    char *s;                       /* 0x4 */
} Line;

extern unsigned char D_30EDCC[];
extern signed char D_580D75, D_580D76, D_580D77, D_580D7C, D_580D7D, D_580D7E, D_580D80, D_580D82, D_580D83;
extern void F_3B498(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int F_3DD5C(char *, const char *, ...);
extern void F_6E6EC(int, int), F_6E714(int, int), F_6E788(int, int), F_6E7F0(int, int), F_6E80C(int, int);
extern void F_6E82C(int, int), F_6E874(int, int);

/* headings */
static const Line top[3] = {
    {0x17, 0x3, "COIN ASSIGNMENTS"},
    {0x13, 0x24, "SELECT WITH SERVICE BUTTON"},
    {0x13, 0x26, "  AND PRESS TEST BUTTON"},
};
/* the cursor */
char D_292504[] = "\x1C";
/* the coin setting's page */
Line D_292508[8] = {
    {0x11, 0x6, "COIN CHUTE TYPE"},
    {0x11, 0x8, "CREDIT TO START      CREDIT"},
    {0x11, 0xA, "CREDIT TO CONTINUE   CREDIT"},
    {0x11, 0xC, "COIN/CREDIT SETTING #"},
    {0x11, 0x10, "COIN CHUTE #1"},
    {0x11, 0x16, "COIN CHUTE #2"},
    {0x11, 0x1C, "MANUAL SETTING"},
    {0x11, 0x1E, "EXIT"},
};
/* the manual setting's page */
Line D_292548[5] = {
    {0x11, 0x8, "COIN TO CREDIT"},
    {0x11, 0xC, "BONUS ADDER"},
    {0x11, 0x10, "COIN CHUTE #1 MULTIPLIER"},
    {0x11, 0x16, "COIN CHUTE #2 MULTIPLIER"},
    {0x11, 0x1E, "EXIT"},
};
/* what a press changes, and the value it changes, per line of each page */
void (*D_292570[5])(int, int) = {F_6E6EC, F_6E714, F_6E788, F_6E7F0, F_6E80C};
signed char *D_292584[5] = {&D_580D7C, &D_580D7E, &D_580D75, &D_580D77, 0};
void (*D_292598[5])(int, int) = {F_6E82C, F_6E82C, F_6E82C, F_6E82C, F_6E874};
signed char *D_2925AC[5] = {&D_580D83, &D_580D76, &D_580D80, &D_580D7D, 0};
static const Line chute[2] = {
    {0x23, 0x6, "  COMMON  "},
    {0x23, 0x6, "INDIVIDUAL"},
};
/* credits to start and to continue */
const signed char D_B2F07[11][2] = {{1, 1}, {2, 1}, {3, 1}, {3, 2}, {4, 1}, {4, 2}, {4, 3}, {5, 1}, {5, 2}, {5, 3}, {5, 4}};
static const signed char pageY[5] = {6, 8, 0xC, 0x1C, 0x1E};
static const signed char manualY[5] = {8, 0xC, 0x10, 0x16, 0x1E};
char *D_2925C0[21] = {
    "1 COIN  1 CREDIT ",
    "1 COIN  2 CREDITS",
    "1 COIN  3 CREDITS",
    "1 COIN  4 CREDITS",
    "1 COIN  5 CREDITS",
    "1 COIN  6 CREDITS",
    "2 COINS 1 CREDIT ",
    "2 COINS 2 CREDITS",
    "2 COINS 3 CREDITS",
    "3 COINS 1 CREDIT ",
    "3 COINS 3 CREDITS",
    "4 COINS 1 CREDIT ",
    "4 COINS 2 CREDITS",
    "4 COINS 5 CREDITS",
    "5 COINS 1 CREDIT ",
    "5 COINS 3 CREDITS",
    "5 COINS 6 CREDITS",
    "4 COINS 4 CREDITS",
    "FREE PLAY        ",
    "5 COINS 2 CREDITS",
    "MANUAL SET       ",
};
/* per coin setting and chute: number of lines, then the lines (D_2925C0) */
signed char D_292614[28][2][6] = {
    {{1, 20, -1, -1, -1, -1}, {1, 20, -1, -1, -1, -1}},
    {{1, 0, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 3, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 4, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {1, 1, -1, -1, -1, -1}},
    {{1, 4, -1, -1, -1, -1}, {1, 1, -1, -1, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {1, 2, -1, -1, -1, -1}},
    {{1, 3, -1, -1, -1, -1}, {1, 3, -1, -1, -1, -1}},
    {{1, 4, -1, -1, -1, -1}, {1, 4, -1, -1, -1, -1}},
    {{1, 5, -1, -1, -1, -1}, {1, 5, -1, -1, -1, -1}},
    {{1, 6, -1, -1, -1, -1}, {1, 6, -1, -1, -1, -1}},
    {{1, 0, -1, -1, -1, -1}, {1, 6, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {1, 6, -1, -1, -1, -1}},
    {{2, 0, 8, -1, -1, -1}, {2, 0, 8, -1, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {2, 0, 8, -1, -1, -1}},
    {{1, 9, -1, -1, -1, -1}, {1, 9, -1, -1, -1, -1}},
    {{1, 11, -1, -1, -1, -1}, {1, 11, -1, -1, -1, -1}},
    {{4, 0, 7, 10, 13, -1}, {4, 0, 7, 10, 13, -1}},
    {{1, 4, -1, -1, -1, -1}, {4, 0, 7, 10, 13, -1}},
    {{1, 14, -1, -1, -1, -1}, {1, 14, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {2, 9, 19, -1, -1, -1}},
    {{3, 6, 12, 15, -1, -1}, {3, 6, 12, 15, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {3, 6, 12, 15, -1, -1}},
    {{5, 1, 7, 10, 17, 16}, {5, 1, 7, 10, 17, 16}},
    {{1, 5, -1, -1, -1, -1}, {5, 0, 7, 10, 17, 16}},
    {{1, 18, -1, -1, -1, -1}, {1, 18, -1, -1, -1, -1}},
};
signed char D_292764[2] = {0x10, 0x16};
/* the second chute's setting when both chutes share one counter */
const signed char D_B30D4[16] = {0, 1, 2, 3, 4, 5, 0xB, 0xC, 0xF, 0x11, 0x12, 0x13, 0x15, 0x17, 0x19, 0x1B};
char *D_292768[10] = {
    "1 COIN  1 CREDIT",
    "1 COIN  1 CREDIT",
    "2 COINS 1 CREDIT",
    "3 COINS 1 CREDIT",
    "4 COINS 1 CREDIT",
    "5 COINS 1 CREDIT",
    "6 COINS 1 CREDIT",
    "7 COINS 1 CREDIT",
    "8 COINS 1 CREDIT",
    "9 COINS 1 CREDIT",
};
char *D_292790[10] = {
    "NO BONUS ADDER",
    "NO BONUS ADDER",
    "2 COINS GIVE 1 EXTRA COINS",
    "3 COINS GIVE 1 EXTRA COINS",
    "4 COINS GIVE 1 EXTRA COINS",
    "5 COINS GIVE 1 EXTRA COINS",
    "6 COINS GIVE 1 EXTRA COINS",
    "7 COINS GIVE 1 EXTRA COINS",
    "8 COINS GIVE 1 EXTRA COINS",
    "9 COINS GIVE 1 EXTRA COINS",
};
char *D_2927B8[10] = {
    "1 COIN COUNTS AS 1 COIN ",
    "1 COIN COUNTS AS 1 COIN ",
    "1 COIN COUNTS AS 2 COINS",
    "1 COIN COUNTS AS 3 COINS",
    "1 COIN COUNTS AS 4 COINS",
    "1 COIN COUNTS AS 5 COINS",
    "1 COIN COUNTS AS 6 COINS",
    "1 COIN COUNTS AS 7 COINS",
    "1 COIN COUNTS AS 8 COINS",
    "1 COIN COUNTS AS 9 COINS",
};

void F_6E0E8(void)
{
    char a[4], b[4];
    unsigned char i;

    F_3B498();
    for (i = 0; i < 3; i++)
        draw_text(top[i].s, D_30EDCC, top[i].x, top[i].y, 0, 0);
    if (D_580D77 == 0) {
        draw_text(D_292504, D_30EDCC, 0xF, pageY[D_580D82], 0, 0);
        for (i = 0; i < 8; i++)
            draw_text(D_292508[i].s, D_30EDCC, D_292508[i].x, D_292508[i].y, 0, 0);
        for (i = 0; i < 5; i++) {
            signed char k, j, n, m, *p;

            switch (i) {
            case 0:
                draw_text(chute[D_580D7C].s, D_30EDCC, chute[D_580D7C].x, chute[D_580D7C].y, 0, 0);
                break;
            case 1:
                F_3DD5C(a, "%d", D_B2F07[D_580D7E][0]);
                F_3DD5C(b, "%d", D_B2F07[D_580D7E][1]);
                draw_text(a, D_30EDCC, 0x24, 8, 0, 0);
                draw_text(b, D_30EDCC, 0x24, 0xA, 0, 0);
                break;
            case 2:
                k = D_580D75;
                if (D_580D7C == 1) {
                    k = D_B30D4[k];
                    draw_text("  ", D_30EDCC, 0x1C, 0x10, 0, 0);
                    draw_text("             ", D_30EDCC, 0x11, 0x16, 0, 0);
                }
                if (k == 0) {
                    draw_text("  ", D_30EDCC, 0x25, 0xC, 0, 0);
                } else {
                    F_3DD5C(a, "%d", k);
                    draw_text(a, D_30EDCC, 0x26, 0xC, 0, 0);
                }
                for (j = 0; j <= (signed char)(D_580D7C ^ 1); j++) {
                    p = D_292614[k][j];
                    n = *p++;
                    m = 0;
                    while ((unsigned int)n-- > 0) {
                        draw_text(D_2925C0[*p], D_30EDCC, 0x20, D_292764[j] + m, 0, 0);
                        p++;
                        m++;
                    }
                }
                break;
            }
        }
    } else {
        draw_text("MANUAL SETTING", D_30EDCC, 0x18, 5, 0, 0);
        draw_text(D_292504, D_30EDCC, 0xF, manualY[D_580D82], 0, 0);
        for (i = 0; i < 5; i++) {
            draw_text(D_292548[i].s, D_30EDCC, D_292548[i].x, D_292548[i].y, 0, 0);
            switch (i) {
            case 0:
                draw_text(D_292768[D_580D83], D_30EDCC, 0x20, 8, 0, 0);
                break;
            case 1:
                draw_text(D_292790[D_580D76], D_30EDCC, 0x20, 0xC, 0, 0);
                break;
            case 2:
                draw_text(D_2927B8[D_580D80], D_30EDCC, 0x15, 0x12, 0, 0);
                break;
            case 3:
                if (D_580D7C == 0)
                    draw_text(D_2927B8[D_580D7D], D_30EDCC, 0x15, 0x18, 0, 0);
                break;
            }
        }
        if (D_580D7C == 1) {
            draw_text("                        ", D_30EDCC, 0x11, 0x16, 0, 0);
            draw_text("  ", D_30EDCC, 0x1C, 0x10, 0, 0);
        }
    }
}
