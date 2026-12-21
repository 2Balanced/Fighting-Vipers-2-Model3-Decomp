/* FUNC 0x5D020 0x280 */
/* RODATA 0xB11CC */
extern unsigned char chute_type, coin_setting_no, cr_rate, credit_remain1, credit_remain2;
extern const char D_B104C[];       /* "%1d" */
extern char D_B1050[];             /* "/" */
extern int sprintf(char *, const char *, ...);
extern void draw_big_text(char *s, short x, short y, short mode);

#define COINS(n, x) \
    if (cr_rate > 1 && n != cr_rate && n != 0) { \
        draw_big_text("COIN", x, 0x2D, 4); \
        sprintf(buf, D_B104C, n); \
        draw_big_text(buf, x + 5, 0x2D, 4); \
        draw_big_text(D_B1050, x + 6, 0x2D, 4); \
        sprintf(buf, D_B104C, cr_rate); \
        draw_big_text(buf, x + 7, 0x2D, 4); \
    } else { \
        draw_big_text("        ", x, 0x2D, 4); \
    }

/* COIN n/m: the coins that do not make a credit yet. */
void draw_coins(void)
{
    char buf[16];

    if (chute_type == 0) {
        if (coin_setting_no != 0x1B) {
            COINS(credit_remain1, 0x17)
        }
    } else {
        COINS(credit_remain1, 0x17)
        COINS(credit_remain2, 0x20)
    }
}
