/* FUNC 0x5D020 0x280 */
/* RODATA 0xB11CC */
extern unsigned char D_580D7C, D_580D75, D_580F0B, D_580F06, D_580F07;
extern const char D_B104C[];       /* "%1d" */
extern char D_B1050[];             /* "/" */
extern int F_3DD5C(char *, const char *, ...);
extern void F_3C384(char *s, short x, short y, short mode);

#define COINS(n, x) \
    if (D_580F0B > 1 && n != D_580F0B && n != 0) { \
        F_3C384("COIN", x, 0x2D, 4); \
        F_3DD5C(buf, D_B104C, n); \
        F_3C384(buf, x + 5, 0x2D, 4); \
        F_3C384(D_B1050, x + 6, 0x2D, 4); \
        F_3DD5C(buf, D_B104C, D_580F0B); \
        F_3C384(buf, x + 7, 0x2D, 4); \
    } else { \
        F_3C384("        ", x, 0x2D, 4); \
    }

void F_5D020(void)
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
