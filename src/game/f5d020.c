/* FUNC 0x5D020 0x280 */
/* RODATA 0xB11CC */
extern unsigned char D_580D7C, D_580D75, D_580F0B, D_580F06, D_580F07;
extern const char D_B104C[];       /* "%1d" */
extern char D_B1050[];             /* "/" */
extern int sprintf(char *, const char *, ...);
extern void draw_big_text(char *s, short x, short y, short mode);

#define COINS(n, x) \
    if (D_580F0B > 1 && n != D_580F0B && n != 0) { \
        draw_big_text("COIN", x, 0x2D, 4); \
        sprintf(buf, D_B104C, n); \
        draw_big_text(buf, x + 5, 0x2D, 4); \
        draw_big_text(D_B1050, x + 6, 0x2D, 4); \
        sprintf(buf, D_B104C, D_580F0B); \
        draw_big_text(buf, x + 7, 0x2D, 4); \
    } else { \
        draw_big_text("        ", x, 0x2D, 4); \
    }

/* COIN n/m: the coins that do not make a credit yet. */
void draw_coins(void)
{
    char buf[16];

    if (D_580D7C == 0) {
        if (D_580D75 != 0x1B) {
            COINS(D_580F06, 0x17)
        }
    } else {
        COINS(D_580F06, 0x17)
        COINS(D_580F07, 0x20)
    }
}
